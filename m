From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: 3.1.3 -> 3.2.3; add additional dependencies
Date: Fri, 02 Oct 2020 12:21:02 +0000
Message-ID: <99061.c702703300@nixpkgs.nixlore.dev>
In-Reply-To: <99061@nixpkgs.nixlore.dev>
References: <99061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99061#issuecomment-702703300
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @doronbehar I don't have enough bandwith to rebuild on staging but I can evaluate the build.

Yes please. Ofborg says it won't evaluate on aarch64, and I only wish to know why. This should do it:

```
git clone https://github.com/andrew-d/nixpkgs --branch andrew/rsync-3.2
cd nixpkgs
nix-build --dry-run --show-trace -A rsync
```
