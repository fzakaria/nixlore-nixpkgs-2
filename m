From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnupg23: add variant for beta 2.3.3
Date: Wed, 28 Apr 2021 21:20:07 +0000
Message-ID: <121083.c828787694@nixpkgs.nixlore.dev>
In-Reply-To: <121083@nixpkgs.nixlore.dev>
References: <121083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121083#issuecomment-828787694
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note, this also includes some changes to the postInstall part of the derivation that lend to copying the derivation, rather than trying to DRY and override it. Plus, it's expected that this is somewhat temporary, whenever gpg2.4 comes out, we'll presumably just keep it  and remove gnupg22 and gnupg23.
