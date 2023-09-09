From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iruby: 0.3 -> 0.7.4, fix build, and add update script
Date: Sat, 09 Sep 2023 13:09:40 +0000
Message-ID: <252278.rc1320561521@nixpkgs.nixlore.dev>
In-Reply-To: <252278.patch.284898d6be53@nixpkgs.nixlore.dev>
References: <252278@nixpkgs.nixlore.dev> <252278.patch.284898d6be53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252278#discussion_r1320561521
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/iruby/update.sh b/pkgs/applications/editors/jupyter-kernels/iruby/update.sh
> @@ -0,0 +1,9 @@
> +#!/usr/bin/env sh
> +
> +# First, manually update Gemfile

Can we also update the Gemfile in a script?
I'm not familiar with Ruby, but this API might work, or there might be something more appropriate.

`GET - /api/v1/versions/[GEM NAME]/latest.json`
https://guides.rubygems.org/rubygems-org-api/
