From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: set an explicit high priority
Date: Tue, 08 Jun 2021 18:32:17 +0000
Message-ID: <126038.c856999919@nixpkgs.nixlore.dev>
In-Reply-To: <126038@nixpkgs.nixlore.dev>
References: <126038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126038#issuecomment-856999919
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should be doing this. Yes, it resolves the issue for `python3`, but there are others out there as well. "It is known" that `nix-env -i` should not be used.
