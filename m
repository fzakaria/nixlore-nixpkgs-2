From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: octavePackages.image doesn't build
Date: Tue, 16 Aug 2022 11:50:30 +0000
Message-ID: <186928.c1216530236@nixpkgs.nixlore.dev>
In-Reply-To: <186928@nixpkgs.nixlore.dev>
References: <186928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186928#issuecomment-1216530236
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed many packages broke ever since the update to 7.1.0, see: https://github.com/NixOS/nixpkgs/issues/168943 . There isn't much we can do, besides fixing these issues upstream, probably at the package level, and not at octave's level.
