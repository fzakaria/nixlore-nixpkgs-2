From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libcoro: init version 0.6
Date: Mon, 10 Oct 2022 09:13:37 +0000
Message-ID: <194669.rc991071983@nixpkgs.nixlore.dev>
In-Reply-To: <194669.patch.add991d237b1@nixpkgs.nixlore.dev>
References: <194669@nixpkgs.nixlore.dev> <194669.patch.add991d237b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194669#discussion_r991071983
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcoro/default.nix b/pkgs/development/libraries/libcoro/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "libcoro";
> +  version = "0.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "jstranik";
> +    repo = "libcoro";
> +    rev = "459692cad0bd4814e2bc655f39d406897af07a4a";

```suggestion
    rev = "refs/tags/v${version}";
```
