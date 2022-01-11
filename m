From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcsclite ships a systemd service unit with an unreplaced ${prefix} variable
Date: Tue, 11 Jan 2022 11:27:10 +0000
Message-ID: <148538.c1009870330@nixpkgs.nixlore.dev>
In-Reply-To: <148538@nixpkgs.nixlore.dev>
References: <148538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148538#issuecomment-1009870330
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@VergeDX Send a PR I guess? Although, I am not sure how useful this option will be, given that, I assume, all other packages have to be linked to the same pcsc that provides the daemon. On the other hand, many other packages have this option, and I don’t know if there is some pattern or policy in NixOS.
