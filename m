From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/spacecookie: convert into settings-style service module
Date: Sun, 11 Apr 2021 23:04:52 +0000
Message-ID: <107766.rc611258337@nixpkgs.nixlore.dev>
In-Reply-To: <107766.rc611056540@nixpkgs.nixlore.dev>
References: <107766@nixpkgs.nixlore.dev> <107766.rc611056540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107766#discussion_r611258337
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18947,6 +18947,9 @@ in
>  
>    sogo = callPackage ../servers/web-apps/sogo { };
>  
> +  spacecookie =
> +    haskell.lib.justStaticExecutables haskellPackages.spacecookie;

> I don't understand why you keep pointing out formatting “issues” on already merged PRs.

If I have 50 tabs open GitHub sometimes just forgets to refresh them and they are only updated after I posted a comment.

> We have no established formatting guideline in the first place

Just do reasonable formatting and that new line there is just because nixfmt enforces a 80 line length which we are not following in nixpkgs anyway.
