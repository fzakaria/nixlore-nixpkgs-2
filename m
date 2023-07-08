From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python310Packages.omegaconf failure to build on darwwin
Date: Sat, 08 Jul 2023 15:11:08 +0000
Message-ID: <242249.c1627373891@nixpkgs.nixlore.dev>
In-Reply-To: <242249@nixpkgs.nixlore.dev>
References: <242249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242249#issuecomment-1627373891
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does seem a bit strange -- is it possible the build is getting OOM-killed?  Unfortunately I don't have a Mac to test on currently -- maybe we want to let Hydra take this up once `pydevd` is building on OS X again?
