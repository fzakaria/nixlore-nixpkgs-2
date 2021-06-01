From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warzone2100: fix build
Date: Tue, 01 Jun 2021 17:41:55 +0000
Message-ID: <125245.c852321759@nixpkgs.nixlore.dev>
In-Reply-To: <125245@nixpkgs.nixlore.dev>
References: <125245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125245#issuecomment-852321759
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, actually this may be the reason why it suddenly started failing. Maybe their build system was detecting nixos as ubuntu, then something in nixos changed that made it detect it as fedora. In this case I think it's better to keep both, maybe with a comment
