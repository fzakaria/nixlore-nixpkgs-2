From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcelemental: 0.25.1 -> 0.26.0
Date: Fri, 06 Oct 2023 09:22:18 +0000
Message-ID: <259235.rc1348469065@nixpkgs.nixlore.dev>
In-Reply-To: <259235.patch.b68f1972fb05@nixpkgs.nixlore.dev>
References: <259235@nixpkgs.nixlore.dev> <259235.patch.b68f1972fb05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259235#discussion_r1348469065
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qcelemental/default.nix b/pkgs/development/python-modules/qcelemental/default.nix
> @@ -6,27 +6,30 @@
> [...]
>    };
>  
>    propagatedBuildInputs = [
>      networkx
>      numpy
>      pint
>      pydantic
> +    poetry-core

Could you please move `poetry-core` to `nativeBuildInputs`?
It's a build-time dependency but not a runtime dependency.
