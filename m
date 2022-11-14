From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs/stdenv: Document updateScript features
Date: Mon, 14 Nov 2022 13:25:45 +0000
Message-ID: <200951.rc1021540207@nixpkgs.nixlore.dev>
In-Reply-To: <200951.patch.90074803e6bb@nixpkgs.nixlore.dev>
References: <200951@nixpkgs.nixlore.dev> <200951.patch.90074803e6bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200951#discussion_r1021540207
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -309,13 +309,51 @@ The attribute can also contain a list, a script followed by arguments to be pass
> [...]
> +    "files": [
> +      "/path/to/nixpkgs/pkgs/development/libraries/volume-key/default.nix"
> +    ]
> +  }
> +]
> +```
> +
> +Unless the returned array contains exactly one object (e.g. `[{}]`), in which case all keys can be omitted and will be determined automatically.

What does that mean?
