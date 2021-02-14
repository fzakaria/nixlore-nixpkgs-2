From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gkrellm: add desktop file, maintainer; other fixups
Date: Sun, 14 Feb 2021 05:46:59 +0000
Message-ID: <112767.rc575757718@nixpkgs.nixlore.dev>
In-Reply-To: <112767.rc575753031@nixpkgs.nixlore.dev>
References: <112767@nixpkgs.nixlore.dev> <112767.rc575753031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112767#discussion_r575757718
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gkrellm/default.nix b/pkgs/applications/misc/gkrellm/default.nix
> @@ -30,6 +31,23 @@ stdenv.mkDerivation rec {
> [...]
> +      comment = "The GNU Krell Monitors";
> +      categories = "System;Monitor;";
> +    })
> +  ];
> +
>    meta = {
>      description = "Themeable process stack of system monitors";
>      longDescription = ''

Sure, I'd be happy to do that.  I can't make the changes right this minute, but I'll do that and squash this down to a single commit.
