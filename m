From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove rest-rewrite fix/hack
Date: Thu, 06 Nov 2025 09:54:16 +0000
Message-ID: <244603.rc2498284338@nixpkgs.nixlore.dev>
In-Reply-To: <244603.patch.577893765661@nixpkgs.nixlore.dev>
References: <244603@nixpkgs.nixlore.dev> <244603.patch.577893765661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244603#discussion_r2498284338
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -16258,6 +16258,12 @@
> [...]
>      name = "Tyler Benster";
>    };
> +  tbidne = {
> +    email = "tbidne@protonmail.com";
> +    github = "tbidne";
> +    githubId = 2856188;
> +    name = "Thomas Bidne";
> +  };

@tbidne it looks like you are not part of the @NixOS/nixpkgs-maintainers team, you likely missed the invite when you became maintainer / the team was created. This means you can't be requested for review properly. Please consider requesting another invite, see https://github.com/NixOS/nixpkgs/tree/master/maintainers#tools-for-maintainers for how to do that.
