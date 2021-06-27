From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: support badPlatforms
Date: Sun, 27 Jun 2021 14:57:08 +0000
Message-ID: <128318.c869176720@nixpkgs.nixlore.dev>
In-Reply-To: <128318@nixpkgs.nixlore.dev>
References: <128318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128318#issuecomment-869176720
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Huh, I can find 0 documentation on the badPlatforms field.

Yes, it is also not 100% safe against removal, but we can easily emulate it in `haskellPackages.mkDerivation` if we want to keep using it.
