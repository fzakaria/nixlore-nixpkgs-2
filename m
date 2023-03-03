From: "patwid" <patwid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strings: add escapeQuery for url encoding
Date: Fri, 03 Mar 2023 17:34:44 +0000
Message-ID: <219235.rc1124800684@nixpkgs.nixlore.dev>
In-Reply-To: <219235.rc1123800668@nixpkgs.nixlore.dev>
References: <219235@nixpkgs.nixlore.dev> <219235.rc1123800668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219235#discussion_r1124800684
X-GitHub-Login: patwid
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

Updated the example, and also the test cases.
