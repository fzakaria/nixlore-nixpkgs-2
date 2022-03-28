From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-{ea,mainline}: {2557,953} -> {2690,992}
Date: Mon, 28 Mar 2022 14:00:27 +0000
Message-ID: <165472.rc836464121@nixpkgs.nixlore.dev>
In-Reply-To: <165472.rc833500967@nixpkgs.nixlore.dev>
References: <165472@nixpkgs.nixlore.dev> <165472.rc833500967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165472#discussion_r836464121
X-GitHub-Login: IvarWithoutBones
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

I haven't, as I had [some issues](https://github.com/NixOS/nixpkgs/pull/84117#discussion_r411703390) with it when initially adding this package. See also https://github.com/NixOS/nixpkgs/issues/8567.
