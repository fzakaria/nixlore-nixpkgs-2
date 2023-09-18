From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: add version tests
Date: Mon, 18 Sep 2023 18:17:06 +0000
Message-ID: <255781.rc1329116152@nixpkgs.nixlore.dev>
In-Reply-To: <255781.patch.0251f2ce555b@nixpkgs.nixlore.dev>
References: <255781@nixpkgs.nixlore.dev> <255781.patch.0251f2ce555b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255781#discussion_r1329116152
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/toilet/default.nix b/pkgs/tools/misc/toilet/default.nix
> @@ -12,6 +12,11 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ pkg-config ];
>    buildInputs = [ libcaca ];
>  
> +  passthru.tests.version = testers.testVersion {
> +    package = toilet;
> +    version = "Version: ${version}";

```suggestion
```
