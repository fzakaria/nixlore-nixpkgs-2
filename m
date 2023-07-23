From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mpv:_0.35.1_=E2=86=92_0.36.0?=
Date: Sun, 23 Jul 2023 22:37:07 +0000
Message-ID: <245104.rc1271570070@nixpkgs.nixlore.dev>
In-Reply-To: <245104.patch.8348a7557094@nixpkgs.nixlore.dev>
References: <245104@nixpkgs.nixlore.dev> <245104.patch.8348a7557094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245104#discussion_r1271570070
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -84,23 +84,24 @@ let
> [...]
>      repo = "mpv";
>      rev = "v${finalAttrs.version}";
> -    sha256 = "sha256-CoYTX9hgxLo72YdMoa0sEywg4kybHbFsypHk1rCM6tM=";
> +    hash = "sha256-82moFbWvfc1awXih0d0D+dHqYbIoGNZ77RmafQ80IOY=";
>    };
>  
>    patches = [
> +    # Revert "meson: use the new build_options method" to avoid a

I am confused.
The old patch was removed and now we have a new patch?
