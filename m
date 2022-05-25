From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oh-my-posh: init at 8.29.4
Date: Wed, 25 May 2022 22:32:17 +0000
Message-ID: <170641.rc882165810@nixpkgs.nixlore.dev>
In-Reply-To: <170641.patch.a7212f5f8555@nixpkgs.nixlore.dev>
References: <170641@nixpkgs.nixlore.dev> <170641.patch.a7212f5f8555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170641#discussion_r882165810
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/oh-my-posh/default.nix b/pkgs/tools/misc/oh-my-posh/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  src = fetchFromGitHub
> +    {
> +      inherit owner;
> +      repo = pname;
> +      rev = "v${version}";
> +      sha256 = "OAS0Uehgy4UFkhe+C7TbFTTBJkAS3G4g8ruyS90DqOQ=";
> +    };

```suggestion
  src = fetchFromGitHub {
    owner = "JanDeDobbeleer";
    repo = "oh-my-posh";
    rev = "v${version}";
    sha256 = "OAS0Uehgy4UFkhe+C7TbFTTBJkAS3G4g8ruyS90DqOQ=";
  };

```
