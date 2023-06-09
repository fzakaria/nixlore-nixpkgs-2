From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lerpn: init at unstable-2023-06-08
Date: Fri, 09 Jun 2023 05:16:41 +0000
Message-ID: <236761.rc1223852820@nixpkgs.nixlore.dev>
In-Reply-To: <236761.patch.fc4f4ab96721@nixpkgs.nixlore.dev>
References: <236761@nixpkgs.nixlore.dev> <236761.patch.fc4f4ab96721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236761#discussion_r1223852820
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lerpn/default.nix b/pkgs/tools/misc/lerpn/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    owner = "alexisvl";
> +    repo = pname;
> +    rev = "df792ae930005415afd4e56950de671cdd23fb26";
> +    sha256 = "sha256-XfQssik8POBgfCbmP3tjUGomE769yrujqJhImd6vxTQ=";
> +  };
> +
> +  dontUseSetuptoolsCheck = true; # doesn't halt
> +

Would you please add `checkPhase`?
The upstream has a test script.

and it is preferable to add `pythonImportsCheck` for a quick check.
