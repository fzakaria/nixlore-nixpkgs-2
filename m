From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] haskellPackages: update stackage and hackage
Date: Thu, 20 Apr 2023 21:28:09 +0000
Message-ID: <227288.c1516969081@nixpkgs.nixlore.dev>
In-Reply-To: <227288@nixpkgs.nixlore.dev>
References: <227288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227288#issuecomment-1516969081
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Gabriella439 Currently we pin dhall to 1.41.2 from stackage, but the newest dhall-nix release requires dhall 1.42.
The simplest solution is to manually pin dhall-nix to the previous version, would that be okay with you?

Edit: Same problem holds for dhall-nixpkgs.
