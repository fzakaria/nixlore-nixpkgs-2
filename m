From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shipwright: init at 7.0.2
Date: Mon, 26 Dec 2022 17:17:08 +0000
Message-ID: <207770.rc1057301882@nixpkgs.nixlore.dev>
In-Reply-To: <207770.patch.02ea919a89de@nixpkgs.nixlore.dev>
References: <207770@nixpkgs.nixlore.dev> <207770.patch.02ea919a89de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207770#discussion_r1057301882
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/shipwright/default.nix b/pkgs/games/shipwright/default.nix
> @@ -0,0 +1,203 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "harbourmasters";
> +    repo = "shipwright";
> +    rev = "776886925172040c8e260afba829aa5c0f448414";
> +    hash = "sha256-nDjaFrlBYXgxBW4BvsEI1uJVvXHgNwsro44B2Td85bI=";
> +    fetchSubmodules = true;
> +  };
> +  rev = src.rev;

This isn't required, you can just refer to `src.rev` at line 117.
```suggestion
```
