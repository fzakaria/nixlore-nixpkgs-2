From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replxx: init at 0.0.4
Date: Fri, 15 Sep 2023 14:17:25 +0000
Message-ID: <255275.rc1327352583@nixpkgs.nixlore.dev>
In-Reply-To: <255275.patch.3fe6e9600394@nixpkgs.nixlore.dev>
References: <255275@nixpkgs.nixlore.dev> <255275.patch.3fe6e9600394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255275#discussion_r1327352583
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/replxx/package.nix b/pkgs/by-name/re/replxx/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "replxx";
> +  version = "0.0.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "AmokHuginnsson";
> +    repo = pname;
> +    rev = "release-${version}";

```suggestion
    rev = "release-${finalAttrs.version}";
```
