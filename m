From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init: chromium darwin
Date: Wed, 19 Jul 2023 19:27:43 +0000
Message-ID: <244152.rc1268580804@nixpkgs.nixlore.dev>
In-Reply-To: <244152.rc1267074406@nixpkgs.nixlore.dev>
References: <244152@nixpkgs.nixlore.dev> <244152.rc1267074406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244152#discussion_r1268580804
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-darwin-app/default.nix b/pkgs/build-support/make-darwin-app/default.nix
> @@ -0,0 +1,74 @@
> +{

That's possibly an even worse name 😬 
make-darwin-bundle literally wraps a binary/executable in an app bundle.

This function isn't really making an app, just unpacking a zip or dmg and copying the app out.
Maybe extract-darwin-app to avoid "unpack?"
