From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: create reproducible .fmt files
Date: Tue, 18 Oct 2022 19:02:08 +0000
Message-ID: <196435.c1282873919@nixpkgs.nixlore.dev>
In-Reply-To: <196435@nixpkgs.nixlore.dev>
References: <196435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196435#issuecomment-1282873919
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `/nix/store/h374kiml5r1gviflbdmgn75001p4dj5j-reproducible_exception_strings.patch.drv` doesn't build for me

Argh, hashes not getting invalidated when the input URL changes strikes again... fixing

@GrahamcOfBorg build tests.texlive
