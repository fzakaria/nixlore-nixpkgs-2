From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dhallPackages.buildDhallUrl: add function for easily building dhall remote imports
Date: Fri, 29 Oct 2021 13:19:00 +0000
Message-ID: <142825.rc739226025@nixpkgs.nixlore.dev>
In-Reply-To: <142825.patch.10c5a4cca54d@nixpkgs.nixlore.dev>
References: <142825@nixpkgs.nixlore.dev> <142825.patch.10c5a4cca54d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142825#discussion_r739226025
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/dhall/build-dhall-url.nix b/pkgs/development/interpreters/dhall/build-dhall-url.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +  # Nix hash of the input Dhall file.
> +  # example: "sha256-ZTSiQUXpPbPfPvS8OeK6dDQE6j6NbP27ho1cg9YfENI="
> +, hash
> +
> +  # Dhall hash of the input Dhall file.
> +  # example: "sha256:6534a24145e93db3df3ef4bc39e2ba743404ea3e8d6cfdbb868d5c83d61f10d2"
> +, dhall-hash

```suggestion
, dhallHash
```

Nix naming convention is camleCase.
