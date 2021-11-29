From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] rnix-lsp: Use nix 2.4
Date: Mon, 29 Nov 2021 01:59:10 +0000
Message-ID: <147754.c981225215@nixpkgs.nixlore.dev>
In-Reply-To: <147754@nixpkgs.nixlore.dev>
References: <147754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147754#issuecomment-981225215
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out I forgot to stage before amending my commit...
This should actually use `nix_2_4` and seems to work on my machine
In case it isn't picked up:
@GrahamcOfBorg build rnix-lsp
