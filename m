From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.mkDerivation: default meta.mainProgram to pname
Date: Thu, 21 Oct 2021 15:25:40 +0000
Message-ID: <142474.c948727139@nixpkgs.nixlore.dev>
In-Reply-To: <142474@nixpkgs.nixlore.dev>
References: <142474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142474#issuecomment-948727139
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes a lot of incorrect data to be generated with no clear way to avoid it, a lot of packages don't have a single executable, yet a `mainProgram` entry will be created.
