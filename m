From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Check if `libpng = libpng12` overrides in all-packages.nix are still necessary
Date: Fri, 03 Nov 2023 21:14:40 +0000
Message-ID: <259879.c1793112969@nixpkgs.nixlore.dev>
In-Reply-To: <259879@nixpkgs.nixlore.dev>
References: <259879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259879#issuecomment-1793112969
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the override is still necessary then move it directly to the default.nix with a comment about why.

may I ask why ? I though preferred way is to override in all-packages. This is also preferred way in pkgs/by-name
https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults
