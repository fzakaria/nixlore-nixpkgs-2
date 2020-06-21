From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pinnwand: init; steck: init at 0.5.0; nixos/tests/pinnwand: init
Date: Sun, 21 Jun 2020 15:18:07 +0000
Message-ID: <89444.rc443229648@nixpkgs.nixlore.dev>
In-Reply-To: <89444.patch.45d5dc2aa928@nixpkgs.nixlore.dev>
References: <89444@nixpkgs.nixlore.dev> <89444.patch.45d5dc2aa928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89444#discussion_r443229648
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pinnwand/default.nix b/pkgs/servers/pinnwand/default.nix
> @@ -14,11 +14,14 @@ let
> [...]
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "0iincxkfyyx85ggx9ilms2f8aq4lcbg3rkqgrr4wlsflzhljqd0p";
> +  src = fetchFromGitHub {
> +    owner = "supakeen";
> +    repo = pname;
> +    rev = version;

```suggestion
    rev ="v${version}";
```
