From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use unmodified (blob-free) U-Boot for the Rock64 board
Date: Fri, 26 Nov 2021 01:40:39 +0000
Message-ID: <145506.c979588657@nixpkgs.nixlore.dev>
In-Reply-To: <145506@nixpkgs.nixlore.dev>
References: <145506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145506#issuecomment-979588657
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main thing is now we know that *for the non-marginal hardware* this is still good, as it was.

This is the scariest thing to get wrong. The failure mode can be extremely harmful, if it ends up corrupting in-memory data, instead of outright crashing.
