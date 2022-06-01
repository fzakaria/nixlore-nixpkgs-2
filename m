From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.buildPython*: allow overriding of the stdenv
Date: Wed, 01 Jun 2022 08:42:46 +0000
Message-ID: <173411.c1143298529@nixpkgs.nixlore.dev>
In-Reply-To: <173411@nixpkgs.nixlore.dev>
References: <173411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173411#issuecomment-1143298529
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually it is maybe better to pass in `mkDerivation` instead as that gives more flexibility.
