From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] pkgs/development: switch to fetchFromGitHub part 5
Date: Mon, 01 Nov 2021 15:25:25 +0000
Message-ID: <144128.rc740300253@nixpkgs.nixlore.dev>
In-Reply-To: <144128.patch.60cee1103dc0@nixpkgs.nixlore.dev>
References: <144128@nixpkgs.nixlore.dev> <144128.patch.60cee1103dc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144128#discussion_r740300253
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/luabind/default.nix b/pkgs/development/libraries/luabind/default.nix
> @@ -1,11 +1,13 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://github.com/luabind/luabind/archive/v0.9.1.tar.gz";
> -    sha256 = "0e5ead50a07668d29888f2fa6f53220f900c886e46a2c99c7e8656842f05ff2d";
> +  src = fetchFromGitHub {
> +    owner = "luabind";
> +    repo = "luabind";
> +    rev = "v0.9.1";

```suggestion
    rev = "v${version}";
```
