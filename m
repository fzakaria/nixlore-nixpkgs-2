From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jekyll: add jekyll-polyglot
Date: Wed, 06 Jan 2021 08:39:53 +0000
Message-ID: <108489.c755164746@nixpkgs.nixlore.dev>
In-Reply-To: <108489@nixpkgs.nixlore.dev>
References: <108489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108489#issuecomment-755164746
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure why this is not triggering rebuilds.

Because the plugin is not enabled by default. You can get a jekyll with this plugin enabled with `nix-shell -p "(pkgs.jekyll.override { withOptionalDependencies = true; })"`
