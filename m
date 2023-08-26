From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] syncthingtray: Fix Nix wrapped path in autostart desktop generation
Date: Sat, 26 Aug 2023 19:07:59 +0000
Message-ID: <251652.c1694483555@nixpkgs.nixlore.dev>
In-Reply-To: <251652@nixpkgs.nixlore.dev>
References: <251652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251652#issuecomment-1694483555
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, why not simply update the package? And use the `-DAUTOSTART_EXEC_PATH` cmake flag, as in the expression in branch `master`.
