From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imagemagick: remove dev outputs from closure
Date: Wed, 03 Aug 2022 00:28:48 +0000
Message-ID: <184922.c1203347933@nixpkgs.nixlore.dev>
In-Reply-To: <184922@nixpkgs.nixlore.dev>
References: <184922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184922#issuecomment-1203347933
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libjxl’s pkg-config files contain a broken includedir but this is not a regression and will be fixed by https://github.com/NixOS/nixpkgs/pull/172150.
