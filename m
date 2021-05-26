From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Wed, 26 May 2021 17:40:46 +0000
Message-ID: <124435.rc639982730@nixpkgs.nixlore.dev>
In-Reply-To: <124435.rc639838724@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.rc639838724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r639982730
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-conduit/default.nix b/pkgs/servers/matrix-conduit/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  pname = "matrix-conduit";
> +  version = "unstable-2021-05-21";
> +
> +  src = fetchFromGitLab {
> +    owner = "famedly";
> +    repo = pname;
> +    rev = "1aec80c57c02ef17475436c530b2ac2bc947b923";
> +    sha256 = "sha256-bz+afiRaGQ5wHRVzEXNoaFuS36JU9sOGjQ/7xQtl458=";

Yeah and it is confusing and the notation isn't consistent because people refuse to stick to *stable* nix as the primary target. `sha256 = "sha256-..."` is odd enough. I am all for the new SRI hashes once we start migrating to `hash = "sha256-..."` everywhere.
