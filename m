From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stage-1: Fix library path in libraries, fix ZFS mount options
Date: Sun, 29 May 2022 19:10:09 +0000
Message-ID: <172707.c1140507231@nixpkgs.nixlore.dev>
In-Reply-To: <172707@nixpkgs.nixlore.dev>
References: <172707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172707#issuecomment-1140507231
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems good to me. But I'd like to see some of the NixOS tests run to make sure this doesn't break anything. I'm not sure which ones would be the right ones to test though.

@flokli was so kind to run installer as well as ZFS tests against master and this PR, thanks!

No new regressions are being introduced with this PR.
