From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] [WIP]: nixosTests.nixos-test-driver
Date: Tue, 25 Jan 2022 10:52:24 +0000
Message-ID: <154168.rc791590384@nixpkgs.nixlore.dev>
In-Reply-To: <154168.patch.9b481db7ba5f@nixpkgs.nixlore.dev>
References: <154168@nixpkgs.nixlore.dev> <154168.patch.9b481db7ba5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154168#discussion_r791590384
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/driver.py b/nixos/lib/test-driver/test_driver/driver.py
> @@ -157,7 +157,6 @@ def create_machine(self, args: Dict[str, Any]) -> Machine:
>              start_command=cmd,
>              name=name,
>              keep_vm_state=args.get("keep_vm_state", False),
> -            allow_reboot=args.get("allow_reboot", False),

Why did you remove allow_reboot?
