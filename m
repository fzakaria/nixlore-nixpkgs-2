From: "bertof" <bertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zscroll: 1.0 -> 2.0.1
Date: Tue, 02 May 2023 08:29:16 +0000
Message-ID: <229336.rc1182243189@nixpkgs.nixlore.dev>
In-Reply-To: <229336.rc1182051302@nixpkgs.nixlore.dev>
References: <229336@nixpkgs.nixlore.dev> <229336.rc1182051302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229336#discussion_r1182243189
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zscroll/default.nix b/pkgs/applications/misc/zscroll/default.nix
> @@ -2,16 +2,16 @@
> [...]
>    namePrefix = "";
>  
>    src = fetchFromGitHub {
>      owner = "noctuid";
>      repo = "zscroll";
> -    rev = "v${version}";
> -    sha256 = "0rf9m1czy19hzpcp8dq9c5zawk0nhwfzzjxlhk9r2n06lhb81ig5";
> +    rev = "${version}";

Both issues fixed
