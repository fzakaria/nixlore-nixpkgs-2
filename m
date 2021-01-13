From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable display core support for all amd gpus
Date: Wed, 13 Jan 2021 08:44:48 +0000
Message-ID: <109105.c759298461@nixpkgs.nixlore.dev>
In-Reply-To: <109105@nixpkgs.nixlore.dev>
References: <109105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109105#issuecomment-759298461
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Kernel rebuilds don't hold up anything else so they should be fine.  In particular it doesn't prevent us from testing other PRs, like a change to e.g. glib would.  It's just that we have lots of kernel modules.
