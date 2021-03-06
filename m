From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cython: 0.29.21 -> 0.29.22, backport Cython 3.0 trashcan support
Date: Sat, 06 Mar 2021 14:30:57 +0000
Message-ID: <115200.c791962286@nixpkgs.nixlore.dev>
In-Reply-To: <115200@nixpkgs.nixlore.dev>
References: <115200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115200#issuecomment-791962286
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I just noticed #114452 while rebasing patches that depended on this. I am afraid the cypari2 upgrade there could cause Sage test failures, so can this land on staging-next directly? If not, I would be grateful if you could drop the cypari2 update from #114452 (https://github.com/NixOS/nixpkgs/pull/114452/commits/7a3db26212b957cf1b210a4fbb85ed3c83c139e9) so I could land it on staging along with Sage test fixes. Thanks!
