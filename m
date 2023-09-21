From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: stop wrapping ping with cap_net_raw
Date: Thu, 21 Sep 2023 09:16:09 +0000
Message-ID: <253764.c1729182666@nixpkgs.nixlore.dev>
In-Reply-To: <253764@nixpkgs.nixlore.dev>
References: <253764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253764#issuecomment-1729182666
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed this in the manual of `ping`:

> ping requires CAP_NET_RAW capability to be executed 1) if the program is used for non-echo queries (see -N option) or when the identification field set to 0 for ECHO_REQUEST (see -e)

Is it still fine to remove the wrapper?

WDYT?
