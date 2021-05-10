From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: 2.6.7 -> 2.7.3
Date: Mon, 10 May 2021 09:26:43 +0000
Message-ID: <120058.c836459634@nixpkgs.nixlore.dev>
In-Reply-To: <120058@nixpkgs.nixlore.dev>
References: <120058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120058#issuecomment-836459634
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not build on x86_64-darwin: https://hydra.nixos.org/build/142630631

Also perhaps note that at merge time, mass-rebuild "breaking changes" for 21.05 [weren't allowed](https://discourse.nixos.org/t/21-05-release-schedule/12528) anymore.  (I can't really judge the risks myself, e.g. level of incompatibility between 2.6 and 2.7.)
