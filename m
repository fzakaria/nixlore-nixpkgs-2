From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dart: 2.12.2 -> 2.13.1
Date: Tue, 15 Jun 2021 19:58:09 +0000
Message-ID: <126979.rc652108653@nixpkgs.nixlore.dev>
In-Reply-To: <126979.patch.f3b913e07cc8@nixpkgs.nixlore.dev>
References: <126979@nixpkgs.nixlore.dev> <126979.patch.f3b913e07cc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126979#discussion_r652108653
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/dart/default.nix b/pkgs/development/interpreters/dart/default.nix
> @@ -2,33 +2,36 @@
> [...]
> +    version = "2.13.1";
>    in
>    {
>      "${version}-x86_64-darwin" = fetchurl {
> -      url = "${base}/stable/release/${version}/sdk/dartsdk-macos-${x86_64}-release.zip";
> -      sha256 = "0h6mpy0kfc842vhg053fyxbjnd8lw1d1shdcsj800048260lxhyd";
> +      url =
> +        "${base}/stable/release/${version}/sdk/dartsdk-macos-${x86_64}-release.zip";

```suggestion
      url = "${base}/stable/release/${version}/sdk/dartsdk-macos-${x86_64}-release.zip";
```
