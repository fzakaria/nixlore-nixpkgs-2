From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GnuCash: refactor in support of enabling GSettings
Date: Wed, 19 Jan 2022 05:23:44 +0000
Message-ID: <152518.rc787358391@nixpkgs.nixlore.dev>
In-Reply-To: <152518.rc781141680@nixpkgs.nixlore.dev>
References: <152518@nixpkgs.nixlore.dev> <152518.rc781141680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152518#discussion_r787358391
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnucash/default.nix b/pkgs/applications/office/gnucash/default.nix
> @@ -1,106 +1,210 @@
> [...]
> +    glibcLocales
> +    wrapGAppsHook
> +
> +    cmake
> +
> +    makeWrapper
> +
> +    aqbanking

Sounds great to me. I just fixed this in 7b74a76d9b8d6dfc097a6578e3f3999392d7cfad . I built locally and ran the cli programs and the gui one. All looks good to me.
