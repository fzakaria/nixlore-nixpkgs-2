From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-language-server: remove
Date: Wed, 03 Aug 2022 23:12:24 +0000
Message-ID: <185071.rc937208397@nixpkgs.nixlore.dev>
In-Reply-To: <185071.patch.459e041236e0@nixpkgs.nixlore.dev>
References: <185071@nixpkgs.nixlore.dev> <185071.patch.459e041236e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185071#discussion_r937208397
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -150,6 +150,7 @@ mapAliases ({
>    python-lz4 = lz4; # added 2018-06-01
>    python_magic = python-magic; # added 2022-05-07
>    python_mimeparse = python-mimeparse; # added 2021-10-31
> +  python-language-server = throw "python-language-server is no longer maintainer, use the python-lsp-server community fork instead."; # Added 2022-08-03

```suggestion
  python-language-server = throw "python-language-server is no longer maintained, use the python-lsp-server community fork instead."; # Added 2022-08-03
```
