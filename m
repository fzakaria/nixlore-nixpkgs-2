From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 9.2 -> 9.3
Date: Tue, 20 Apr 2021 01:40:49 +0000
Message-ID: <116365.c822907281@nixpkgs.nixlore.dev>
In-Reply-To: <116365@nixpkgs.nixlore.dev>
References: <116365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116365#issuecomment-822907281
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Earlier today I realized that Sage 9.2 is [broken on master](https://nix-cache.s3.amazonaws.com/log/apk58ww8bgsfcixmz9jdns2zf9lc2vz4-sage-tests-9.2.drv) (four tests, some/all using Singular, produce different results). So instead of debugging that, I tied up some loose ends on my branch. With today's chagnes, I believe the Sage 9.3 upgrade is ready for review.

If it gets reviewed before 21.05, I think we should include it into the May release. Sage doesn't really change much between the RC stage and the final release, and we wouldn't have to chase what changed in master (but if I had to guess, I would guess the FLINT upgrade).
