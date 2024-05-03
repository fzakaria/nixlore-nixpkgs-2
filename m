From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-rss-plugin-af-readability: init at unstable-2025-10-16
Date: Fri, 03 May 2024 16:18:23 +0000
Message-ID: <257927.c2093325753@nixpkgs.nixlore.dev>
In-Reply-To: <257927@nixpkgs.nixlore.dev>
References: <257927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257927#issuecomment-2093325753
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is my full tt-rss nix config:
> …
>   plugins = [ "auth_internal" "auto_assign_labels" ];
>   pluginPackages = [ pkgs.tt-rss-plugin-readability ];


This is a bit harder to test.
IMHO the plugins might need to be pulled in the `tt-rss` package, not in the nixos modules.
