From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Sun, 30 May 2021 14:09:37 +0000
Message-ID: <123287.c851006494@nixpkgs.nixlore.dev>
In-Reply-To: <123287@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#issuecomment-851006494
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@a12l 

About desktopItems, this is not hard.
Just look how dirdiff implements this:

https://github.com/NixOS/nixpkgs/blob/8284fc30c84ea47e63209d1a892aca1dfcd6bdf3/pkgs/tools/text/dirdiff/default.nix

Focus on the lines 12, 37-46.
