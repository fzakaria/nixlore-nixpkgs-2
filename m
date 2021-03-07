From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] isabelle: 2020 -> 2021
Date: Sun, 07 Mar 2021 16:21:32 +0000
Message-ID: <115339.rc589053316@nixpkgs.nixlore.dev>
In-Reply-To: <115339.patch.c30bf7628a46@nixpkgs.nixlore.dev>
References: <115339@nixpkgs.nixlore.dev> <115339.patch.c30bf7628a46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115339#discussion_r589053316
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/naproche/default.nix b/pkgs/applications/science/logic/naproche/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "755224402e36bf8276c9e3d5a8eeb024bb911b85";
> +    sha256 = "0zlxj10iksnn3j295b91n23y9cxwxa8d95c326karsv59bpzvaz3";
> +  };
> +  isExecutable = true;
> +  # test suite requires 'stack exec'
> +  doCheck = false;
> +  libraryToolDepends = [ hpack ];
> +  executableHaskellDepends = [

```suggestion
  libraryToolDepends = [ hpack ];

  executableHaskellDepends = [
```
