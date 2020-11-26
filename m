From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Doc: Converted Bower docs from xml to md
Date: Thu, 26 Nov 2020 12:56:39 +0000
Message-ID: <105021.rc531011110@nixpkgs.nixlore.dev>
In-Reply-To: <105021.patch.2eb20aa8ce72@nixpkgs.nixlore.dev>
References: <105021@nixpkgs.nixlore.dev> <105021.patch.2eb20aa8ce72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105021#discussion_r531011110
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/bower.section.md b/doc/languages-frameworks/bower.section.md
> @@ -0,0 +1,119 @@
> [...]
> +
> +* `gulp` requires `HOME` to refer to a writeable directory.
> +
> +* The actual build command. Other tools could be used.
> +
> +## Troubleshooting {#ssec-bower2nix-troubleshooting}
> +
> +`ENOCACHE` errors from `buildBowerComponents`

This should probably be heading. And the stuff below, paragraphs instead of quotes.
