From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.05] pixman: Apply fix for integer overflow in pixman_sample_floor_y
Date: Mon, 07 Nov 2022 22:21:54 +0000
Message-ID: <199676.c1306308049@nixpkgs.nixlore.dev>
In-Reply-To: <199676@nixpkgs.nixlore.dev>
References: <199676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199676#issuecomment-1306308049
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually having said that I'm really confused over whether all of the contents of `download.nix` are actually used, because if we take poppler for example, the derivation contains patches to make it work with poppler 22.x (presumably the system poppler). Perhaps @7c6f434c can throw some light on this?
