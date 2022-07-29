From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] purple-signald: init at 0.11.0
Date: Fri, 29 Jul 2022 17:56:23 +0000
Message-ID: <183590.rc933499940@nixpkgs.nixlore.dev>
In-Reply-To: <183590.patch.09abddcb9f64@nixpkgs.nixlore.dev>
References: <183590@nixpkgs.nixlore.dev> <183590.patch.09abddcb9f64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183590#discussion_r933499940
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-signald/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-signald/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "purple-signald";
> +  version = "0.11.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "hoehermann";
> +    repo = "libpurple-signald";
> +    rev = "ebd7abf91135d2b8f77752ddaffdd989982e55ec";

```suggestion
    rev = "v${version}";
```
