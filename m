From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strings: add escapeQuery for url encoding
Date: Thu, 02 Mar 2023 22:45:07 +0000
Message-ID: <219235.rc1123814393@nixpkgs.nixlore.dev>
In-Reply-To: <219235.rc1123800668@nixpkgs.nixlore.dev>
References: <219235@nixpkgs.nixlore.dev> <219235.rc1123800668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219235#discussion_r1123814393
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -355,6 +355,21 @@ rec {
> [...]
> +  /* Escape the string so it can be safely placed inside a URL
> +     query.
> +
> +     Type: escapeQuery = string -> string
> +
> +     Example:
> +       escapeQuery "foo bar"
> +       => "foo%20bar"

How would you make it a parameter if you don't leave room for it now?
