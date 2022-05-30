From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Mon, 30 May 2022 01:08:49 +0000
Message-ID: <175128.rc884354576@nixpkgs.nixlore.dev>
In-Reply-To: <175128.rc884327182@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.rc884327182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884354576
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-aux/pandoc-filters/docbook-writer/html-elements.lua b/doc/build-aux/pandoc-filters/docbook-writer/html-elements.lua
> @@ -0,0 +1,11 @@
> [...]
> +
> +function RawInline(elem)
> +  if elem.format == 'html' and elem.text == '`' then
> +    return pandoc.RawInline('docbook', '<keycap>')
> +  elseif elem.format == 'html' and elem.text == '`' then
> +    return pandoc.RawInline('docbook', '</keycap>')
> +  end
> +end

@jtojnar contributed it in https://github.com/davidak/nixpkgs/pull/1 :)

i hope merging this PR does not take too long
