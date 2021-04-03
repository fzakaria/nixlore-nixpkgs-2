From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterdiscordctl: 1.7.0 -> 1.7.1
Date: Sat, 03 Apr 2021 00:08:36 +0000
Message-ID: <118361.rc606520627@nixpkgs.nixlore.dev>
In-Reply-To: <118361.patch.a1579f7076b7@nixpkgs.nixlore.dev>
References: <118361@nixpkgs.nixlore.dev> <118361.patch.a1579f7076b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118361#discussion_r606520627
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/betterdiscordctl/default.nix b/pkgs/tools/misc/betterdiscordctl/default.nix
> @@ -2,22 +2,15 @@
> [...]
>      repo = "betterdiscordctl";
>      rev = "v${version}";
> -    sha256 = "0qpmm5l8jhm7k0kqblc0bnr9fl4b6z8iddhjar03bb4kqgr962fa";
> +    sha256 = "12c3phcfwl4p2jfh22ihm57vxw4nq5kwqirb7y4gzc91swfh5yj1";
>    };
>  
> -  patches = [
> -    (fetchpatch { # Required till https://github.com/bb010g/betterdiscordctl/pull/67 is merged upstream.

Please remove fetchpatch from inputs.
