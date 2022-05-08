From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: build offline documentation
Date: Sun, 08 May 2022 22:03:29 +0000
Message-ID: <172016.c1120494328@nixpkgs.nixlore.dev>
In-Reply-To: <172016@nixpkgs.nixlore.dev>
References: <172016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172016#issuecomment-1120494328
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Having $doc as symlink by itself does not work: `nix-env -i ./result-doc` succeeds, but ~/.nix-profile/share/doc/nginx does not appear.
