From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Thu, 13 Jul 2023 19:34:47 +0000
Message-ID: <237439.rc1262980788@nixpkgs.nixlore.dev>
In-Reply-To: <237439@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1262980788
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -230,185 +230,43 @@ There are a few naming guidelines:
> [...]
> +  pname = "libfoo";
> +  version = "...";
>  
> -    - `data/sgml+xml/stylesheets/xslt` (e.g. `docbook-xsl`)
> +  buildInputs = [ libbar ];
>  
> -- **If it’s a _theme_ for a _desktop environment_, a _window manager_ or a _display manager_:**
> +  makeFlags = lib.optional enableBaz "BAZ=1";

```suggestion
```

This isn't needed.
