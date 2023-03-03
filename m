From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strings: add escapeQuery for url encoding
Date: Fri, 03 Mar 2023 19:28:04 +0000
Message-ID: <219235.rc1124923303@nixpkgs.nixlore.dev>
In-Reply-To: <219235.patch.7089294f1006@nixpkgs.nixlore.dev>
References: <219235@nixpkgs.nixlore.dev> <219235.patch.7089294f1006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219235#discussion_r1124923303
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -355,6 +355,22 @@ rec {
> [...]
> +  /* Escape the string so it can be safely placed inside a URL
> +     query.
> +
> +     Type: escapeURL = string -> string
> +
> +     Example:
> +       escapeURL "foo/bar"
> +       => "foo%2Fbar"

```suggestion
     Type: escapeURL :: string -> string

     Example:
       escapeURL "foo/bar baz"
       => "foo%2Fbar%20baz"
```
