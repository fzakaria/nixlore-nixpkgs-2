From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.splot: fix build
Date: Wed, 22 Jul 2020 06:51:12 +0000
Message-ID: <93557.rc458572308@nixpkgs.nixlore.dev>
In-Reply-To: <93557.rc457777293@nixpkgs.nixlore.dev>
References: <93557@nixpkgs.nixlore.dev> <93557.rc457777293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93557#discussion_r458572308
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1391,4 +1391,9 @@ self: super: {
>    gi-soup = doJailbreak super.gi-soup;
>    gi-webkit2 = doJailbreak super.gi-webkit2;
>  
> +  # Upstream PR: https://github.com/jkff/splot/pull/9
> +  splot = appendPatch (unmarkBroken super.splot) (pkgs.fetchpatch {

@cdepillabout done.
