From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: expose mkExtension
Date: Tue, 29 Jun 2021 11:40:19 +0000
Message-ID: <128521.rc660533052@nixpkgs.nixlore.dev>
In-Reply-To: <128521.rc660522374@nixpkgs.nixlore.dev>
References: <128521@nixpkgs.nixlore.dev> <128521.rc660522374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128521#discussion_r660533052
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -59,6 +59,72 @@ lib.makeScope pkgs.newScope (self: with self; {
>      pname = "php-${pname}";
>    });
>  
> +  # Function to build a single php extension based on the php version.

I updated the documentation to this:
```
  # Function to build an extension which is shipped as part of the php
  # source, based on the php version.
```

Personally, I think `mkBundledExtension` is a bit of a mouthful, so I left it as `mkExtension`. I don't care too much, though, so if anyone prefers `mkBundledExtension` let me know and I'll rename it.
