From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] obs-studio: 27.0.1 -> 27.2.0
Date: Fri, 31 Dec 2021 12:58:16 +0000
Message-ID: <152697.c1003370599@nixpkgs.nixlore.dev>
In-Reply-To: <152697@nixpkgs.nixlore.dev>
References: <152697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152697#issuecomment-1003370599
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

obs-nvfbc just worked after updating it.

obs-websocket is a bit more problematic, because the patches to make it build with the new OBS Studio are hard to backport to their latest release. The do have an alpha version out that does build against the new OBS, but according to their docs, this has no supported clients yet, so users will find that pretty useless. I've updated it nevertheless for now.
