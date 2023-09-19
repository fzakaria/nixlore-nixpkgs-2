From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bandwhich: unstable-2023-09-11 -> 0.21.0
Date: Tue, 19 Sep 2023 13:58:26 +0000
Message-ID: <256105.rc1330178179@nixpkgs.nixlore.dev>
In-Reply-To: <256105.patch.7fe536fa2d72@nixpkgs.nixlore.dev>
References: <256105@nixpkgs.nixlore.dev> <256105.patch.7fe536fa2d72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256105#discussion_r1330178179
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/bandwhich/default.nix b/pkgs/tools/networking/bandwhich/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "0.21.0";
>  
>    src = fetchFromGitHub {
>      owner = "imsnif";
>      repo = pname;
> -    rev = "eba356220cc06254b96cd3241bc80ab7a0ab017b";
> -    hash = "sha256-qrVGUbVbURXSKJy28mhpwVkzSGgct8PPOnwb0FdVWtE=";
> +    rev = if version == "0.21.0" then "v${version}" else "eba356220cc06254b96cd3241bc80ab7a0ab017b";

Why the if?
