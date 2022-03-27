From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-{ea,mainline}: {2557,953} -> {2690,992}
Date: Sun, 27 Mar 2022 12:39:52 +0000
Message-ID: <165472.rc835901609@nixpkgs.nixlore.dev>
In-Reply-To: <165472.rc833500967@nixpkgs.nixlore.dev>
References: <165472@nixpkgs.nixlore.dev> <165472.rc833500967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165472#discussion_r835901609
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/yuzu/default.nix b/pkgs/applications/emulators/yuzu/default.nix
> @@ -1,28 +1,40 @@
> [...]
> +
>      src = fetchFromGitHub {
>        owner = "pineappleEA";
>        repo = "pineapple-src";
>        rev = "EA-${version}";
> -      sha256 = "013xxgyn8y5fv0xbrm0zfl9xmi0gx4hpflrbjskg1hcvb2bjqyvj";
> +      sha256 = "sha256-TTfjJBqbIRsHa8draDpqSvozGbgA5/SPSSHV7IESLEg=";
> +      fetchSubmodules = true;

Did you try if only leaveDotGit works?
