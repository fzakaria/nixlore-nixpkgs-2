From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: init at 0.5.4 and replace curl-impersonate-bin
Date: Tue, 04 Oct 2022 13:41:27 +0000
Message-ID: <194310.rc986882501@nixpkgs.nixlore.dev>
In-Reply-To: <194310.rc986876309@nixpkgs.nixlore.dev>
References: <194310@nixpkgs.nixlore.dev> <194310.rc986876309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194310#discussion_r986882501
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl-impersonate/update.py b/pkgs/tools/networking/curl-impersonate/update.py
> @@ -0,0 +1,104 @@
> +#!/usr/bin/env nix-shell

I think you could write this in bash, but when I started trying to parse the makefile in bash the code got large and annoying real fast (so I switched to Python). If it's really desired, I can probably rewrite it in bash when I have time
