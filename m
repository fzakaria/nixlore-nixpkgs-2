From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.hacl-star-raw: Fix darwin stdenv
Date: Fri, 05 May 2023 09:06:56 +0000
Message-ID: <230069.c1535958361@nixpkgs.nixlore.dev>
In-Reply-To: <230069@nixpkgs.nixlore.dev>
References: <230069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230069#issuecomment-1535958361
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @wegank is there a cleaner way of doing this?

~Probably `pkgs.darwin.apple_sdk_11_0.callPackage`?~
