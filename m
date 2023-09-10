From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: stop wrapping ping with cap_net_raw
Date: Sun, 10 Sep 2023 08:11:32 +0000
Message-ID: <253764.r1618766785@nixpkgs.nixlore.dev>
In-Reply-To: <253764@nixpkgs.nixlore.dev>
References: <253764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253764#pullrequestreview-1618766785
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nice, I didn't this was possible. I tested with `nixosTests.static` after replacing all ping commands with `sudo -u nobody ping` and it works!

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>
