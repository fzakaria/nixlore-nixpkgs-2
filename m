From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/mandoc: init; nixos/documentation: refactor
Date: Wed, 24 Nov 2021 16:46:55 +0000
Message-ID: <139333.rc756261111@nixpkgs.nixlore.dev>
In-Reply-To: <139333.patch.1b4aa04f5bc4@nixpkgs.nixlore.dev>
References: <139333@nixpkgs.nixlore.dev> <139333.patch.1b4aa04f5bc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139333#discussion_r756261111
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -10,4 +10,6 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  ## Backward Incompatibilities {#sec-release-22.05-incompatibilities}
>  
> +- `documentation.man` has been refactored to support choosing a man implementation other than GNU's `man-db`. This required a backwards compatibility: `documentation.man.manualPages` has been renamed to `documentation.man.man-db.manualPages`. To use the new alternative man implementation `mandoc`, use `documentation.man = { enable = true; man-db.enable = false; mandoc.enable = true; }`.

Same as above, a backwards compatibliity
