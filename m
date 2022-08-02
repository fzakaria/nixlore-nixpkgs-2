From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdns: unmark broken
Date: Tue, 02 Aug 2022 22:58:17 +0000
Message-ID: <184640.c1203292617@nixpkgs.nixlore.dev>
In-Reply-To: <184640@nixpkgs.nixlore.dev>
References: <184640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184640#issuecomment-1203292617
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I remember why we marked this broken: ``nix build .#ncdns.go-modules --rebuild`` fails which means the vendor tarball is outdated right now.
