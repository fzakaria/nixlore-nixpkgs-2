From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: minor fixes for `nixos-build-vms(8)`
Date: Thu, 12 Aug 2021 21:56:14 +0000
Message-ID: <133675.rc688111437@nixpkgs.nixlore.dev>
In-Reply-To: <133675.patch.e1ec5acd3137@nixpkgs.nixlore.dev>
References: <133675@nixpkgs.nixlore.dev> <133675.patch.e1ec5acd3137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133675#discussion_r688111437
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -1061,7 +1062,8 @@ def clean_up() -> None:
>                  process.terminate()
>          log.close()
>  
> +    interactive = args.interactive or (not bool(testscript))

nice!
