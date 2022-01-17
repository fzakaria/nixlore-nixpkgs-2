From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GnuCash: refactor in support of enabling GSettings
Date: Mon, 17 Jan 2022 17:12:20 +0000
Message-ID: <152518.rc786183270@nixpkgs.nixlore.dev>
In-Reply-To: <152518.rc781141680@nixpkgs.nixlore.dev>
References: <152518@nixpkgs.nixlore.dev> <152518.rc781141680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152518#discussion_r786183270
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

> I think you messed something up with this change.

I'm confused. Everything builds just fine, checks are green, and everything works locally on my machine. What do you see that's broken?
