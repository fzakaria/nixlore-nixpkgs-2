From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpcap: move dev things to extra output
Date: Mon, 16 May 2022 16:21:36 +0000
Message-ID: <170415.c1127875181@nixpkgs.nixlore.dev>
In-Reply-To: <170415@nixpkgs.nixlore.dev>
References: <170415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170415#issuecomment-1127875181
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a few packages using libpcap that won't build anymore.  I quickly tried a few things with `tcpreplay` but without success (pkg-config, .dev).
- https://hydra.nixos.org/build/176569643
- https://hydra.nixos.org/build/176603394
- https://hydra.nixos.org/build/176551411
- https://hydra.nixos.org/build/176571580
- https://hydra.nixos.org/build/176516833
- https://hydra.nixos.org/build/176556426
