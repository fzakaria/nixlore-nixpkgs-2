From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.argilla: init at 1.8.0
Date: Tue, 06 Jun 2023 11:18:00 +0000
Message-ID: <235951.rc1219446555@nixpkgs.nixlore.dev>
In-Reply-To: <235951.patch.dbce6a4505c7@nixpkgs.nixlore.dev>
References: <235951@nixpkgs.nixlore.dev> <235951.patch.dbce6a4505c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235951#discussion_r1219446555
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/argilla/default.nix b/pkgs/development/python-modules/argilla/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pytest
> +  ];
> +
> +  meta = with lib; {
> +    description = "Argilla: the open-source data curation platform for LLMs";
> +    homepage = "https://docs.argilla.io/";

Personally I prefer the URL to the source repository here, because getting to the docs from there is easy, while getting from the docs to GitHub is annoying.

Also add a meta.changelog here.
