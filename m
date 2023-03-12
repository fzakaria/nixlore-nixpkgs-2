From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dxvk: fix DLL override setup
Date: Sun, 12 Mar 2023 14:37:19 +0000
Message-ID: <220824.rc1133266784@nixpkgs.nixlore.dev>
In-Reply-To: <220824.patch.b09533e71e10@nixpkgs.nixlore.dev>
References: <220824@nixpkgs.nixlore.dev> <220824.patch.b09533e71e10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220824#discussion_r1133266784
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/dxvk/setup_dxvk.sh b/pkgs/misc/dxvk/setup_dxvk.sh
> @@ -261,5 +261,5 @@ done

Running the script with no arguments yields:
```
[nix-shell:~/git/nixpkgs]$ setup_dxvk.sh
/nix/store/yxi50hdrs81bkxz1wqgmgyidw57rhnrl-dxvk/bin/setup_dxvk.sh: line 45: $1: unbound variable
```
Could you fix that while we're here?
