From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/doc: add md-to-db.sh, convert some sections to CommonMark, add 21.11 release notes stub
Date: Thu, 24 Dec 2020 04:27:31 +0000
Message-ID: <107444.rc548376877@nixpkgs.nixlore.dev>
In-Reply-To: <107444.rc547892744@nixpkgs.nixlore.dev>
References: <107444@nixpkgs.nixlore.dev> <107444.rc547892744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107444#discussion_r548376877
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/md-to-db.sh b/nixos/doc/manual/md-to-db.sh
> @@ -0,0 +1,32 @@
> +#! /usr/bin/env nix-shell
> +#! nix-shell -I nixpkgs=channel:nixpkgs-unstable -i bash -p pandoc
> +
> +# This script is temporarily needed while we transition the manual to
> +# CommonMark. It converts the .md files in the regular manual folder
> +# into DocBook files in the from_md folder.

> I'll update this to add myself to CODEOWNERS so I can monitor/enforce proper changes to the files.

I've added myself to CODEOWNERS
