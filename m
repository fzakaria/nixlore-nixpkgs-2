From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: set SOURCE_DATE_EPOCH to a value python supports
Date: Sun, 14 Jun 2020 07:20:16 +0000
Message-ID: <89794.c643729531@nixpkgs.nixlore.dev>
In-Reply-To: <89794@nixpkgs.nixlore.dev>
References: <89794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89794#issuecomment-643729531
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't agree that we have to switch nix store dates. In a nix-shell it is enough to have SOURCE_DATE_EPOCH with the value given here set for python wheels to be build successfully. If that is all arguments against changing this value I would like to proceed to merge it.
