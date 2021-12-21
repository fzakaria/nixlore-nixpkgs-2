From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] openssl_1_0_2: drop
Date: Tue, 21 Dec 2021 19:04:45 +0000
Message-ID: <150880.c999023000@nixpkgs.nixlore.dev>
In-Reply-To: <150880@nixpkgs.nixlore.dev>
References: <150880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150880#issuecomment-999023000
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been looking into this. Tried more recent versions of network_cmds but none of them builds. I suspect network_cmds is more deeply tied into the system libraries than we'd like.

I'm afraid we won't be able to update network_cmds without a complete SDK bump. However, I'm not sure the network_cmds from 10.13.6 will work with a more recent OpenSSL.

It should be possible to get rid of openssl_1_0_2 for aarch64-darwin though IIUC, because that uses the 11.0 SDK.
