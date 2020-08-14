From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] systemd: 245.6 -> 246
Date: Fri, 14 Aug 2020 05:04:38 +0000
Message-ID: <94354.rc470411809@nixpkgs.nixlore.dev>
In-Reply-To: <94354.rc470179635@nixpkgs.nixlore.dev>
References: <94354@nixpkgs.nixlore.dev> <94354.rc470179635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94354#discussion_r470411809
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd.nix b/nixos/tests/systemd.nix
> @@ -145,8 +145,8 @@ import ./make-test-python.nix ({ pkgs, ... }: {
>  
>          output = machine.succeed("systemctl show | grep Watchdog")
>          assert "RuntimeWatchdogUSec=30s" in output

https://github.com/systemd/systemd/issues/15726 & https://github.com/systemd/systemd/pull/15932 may be relevant here.
