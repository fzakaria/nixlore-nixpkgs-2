From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] sdrangel: 6.18.1 -> 6.20.3
Date: Sat, 16 Jul 2022 20:56:47 +0000
Message-ID: <169078.rc922720634@nixpkgs.nixlore.dev>
In-Reply-To: <169078.patch.0e050b70208e@nixpkgs.nixlore.dev>
References: <169078@nixpkgs.nixlore.dev> <169078.patch.0e050b70208e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169078#discussion_r922720634
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libmirisdr-4/default.nix b/pkgs/development/libraries/libmirisdr-4/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "libmirisdr-4";
> +  version = "1.1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "f4exb";
> +    repo = "${pname}";

```suggestion
    repo = "libmirisdr-4";
```
