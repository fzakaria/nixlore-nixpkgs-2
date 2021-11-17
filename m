From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xmrig: add kernel module msr
Date: Wed, 17 Nov 2021 21:21:19 +0000
Message-ID: <146422.c972049545@nixpkgs.nixlore.dev>
In-Reply-To: <146422@nixpkgs.nixlore.dev>
References: <146422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146422#issuecomment-972049545
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the hardening and added a comment explaining why it runs as `root`. Talking with members of the monero mining community I was informed that most of them just run the software as `sudo`, so I guess that it might be nice to leverage the responsibility to the end-user.
