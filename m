From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x11: default to the modesetting driver
Date: Sun, 26 Feb 2023 14:04:29 +0000
Message-ID: <218437.c1445369913@nixpkgs.nixlore.dev>
In-Reply-To: <218437@nixpkgs.nixlore.dev>
References: <218437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218437#issuecomment-1445369913
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really know about nuances.  Maybe in some cases there's a reason why people might prefer the "older" ones, but those can always choose explicitly.

When I experimented with intel settings last year, I was unable to avoid tearing with the `modesetting` driver and therefore switched to `intel`.  (but this PR changes nothing around Intel GPUs anyway)
