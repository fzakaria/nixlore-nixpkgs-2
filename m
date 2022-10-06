From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Thu, 06 Oct 2022 11:49:16 +0000
Message-ID: <189539.rc988933796@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc988726690@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc988726690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r988933796
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -275,6 +275,51 @@ mkYarnPackage rec {
> [...]
> +    maintainers = with maintainers; [ winter ];
> +  };
> +}
> +```
> +
> +#### Arguments {#javascript-buildNpmPackage-arguments}
> +
> +* `npmDepsHash`: The output hash of the dependencies for this project. Can be calculated in advance with `prefetch-npm-deps`.

It takes a single argument (a path to a `package-lock.json`), guess I can include that/an example as a subsection and link to it.
