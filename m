From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/update-users-groups: add support for account expiry
Date: Sun, 27 Aug 2023 20:01:33 +0000
Message-ID: <246772.c1694748859@nixpkgs.nixlore.dev>
In-Reply-To: <246772@nixpkgs.nixlore.dev>
References: <246772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246772#issuecomment-1694748859
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can use `Time::Piece` instead which does cross compile and also offers the needed functions. It's also a smaller library.

I'll test this and make a PR.
