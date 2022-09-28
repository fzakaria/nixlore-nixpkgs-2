From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongosh package uses wrong node version v14.20.0 but needs >= 16.15.0
Date: Wed, 28 Sep 2022 14:17:34 +0000
Message-ID: <187337.c1260984840@nixpkgs.nixlore.dev>
In-Reply-To: <187337@nixpkgs.nixlore.dev>
References: <187337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187337#issuecomment-1260984840
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be fixed by #193337 which brings `nodePackages` up to Node.js 18, if someone would like to test a newer mongosh
