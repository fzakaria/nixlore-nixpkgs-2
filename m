From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl: add Krew plugins
Date: Tue, 27 Sep 2022 08:53:34 +0000
Message-ID: <193155.c1259193710@nixpkgs.nixlore.dev>
In-Reply-To: <193155@nixpkgs.nixlore.dev>
References: <193155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193155#issuecomment-1259193710
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TBH I don't think this is a good idea. The nixpkgs `kubectl` is too closely tied to the main `kubernetes` derivation and the kubernetes nixos module to add an additional layer of plugins. I'd suggest having this in an external repo wrapping a pre-built `kubectl` than can be easily overridden.
