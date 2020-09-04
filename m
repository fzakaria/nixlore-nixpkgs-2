From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apparmor: fix and improve the service
Date: Fri, 04 Sep 2020 23:59:51 +0000
Message-ID: <93457.c687480382@nixpkgs.nixlore.dev>
In-Reply-To: <93457@nixpkgs.nixlore.dev>
References: <93457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93457#issuecomment-687480382
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to revert https://github.com/NixOS/nixpkgs/pull/96034 in favor of this PR. Also, having a `parserConfig` does not seem needed, since one can directly put extra config lines in `environment.etc."apparmor/parser.conf".text`.
