From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: init at 0.5.4 and replace curl-impersonate-bin
Date: Sun, 09 Oct 2022 10:46:20 +0000
Message-ID: <194310.rc990771640@nixpkgs.nixlore.dev>
In-Reply-To: <194310.rc986876309@nixpkgs.nixlore.dev>
References: <194310@nixpkgs.nixlore.dev> <194310.rc986876309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194310#discussion_r990771640
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl-impersonate/update.py b/pkgs/tools/networking/curl-impersonate/update.py
> @@ -0,0 +1,104 @@
> +#!/usr/bin/env nix-shell

Now that we don't need to fetch other libraries the default nix-update $name might already be enough.
