From: "ingenieroariel" <ingenieroariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: 1.2.1 -> 1.3.1-beta.1
Date: Wed, 02 Sep 2020 19:05:50 +0000
Message-ID: <95369.rc482316942@nixpkgs.nixlore.dev>
In-Reply-To: <95369.rc482205318@nixpkgs.nixlore.dev>
References: <95369@nixpkgs.nixlore.dev> <95369.rc482205318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95369#discussion_r482316942
X-GitHub-Login: ingenieroariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -297,7 +297,6 @@ self: super: {
>    hsbencher = dontCheck super.hsbencher;
>    hsexif = dontCheck super.hsexif;
>    hspec-server = dontCheck super.hspec-server;
> -  HTF = dontCheck super.HTF;

I think this was a mistake, I see no rationale for removing it. Sending in a new version of this PR.
