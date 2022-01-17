From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mosquitto: wait for network-online.target, not network.target
Date: Mon, 17 Jan 2022 20:08:25 +0000
Message-ID: <155407.r854754106@nixpkgs.nixlore.dev>
In-Reply-To: <155407@nixpkgs.nixlore.dev>
References: <155407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155407#pullrequestreview-854754106
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

i've been having mosquitto fail to recover from a network outage
other things seem to recover from that once `network-online.target` is reached
and manually restarting mosquitto after that works

based on that this seems like an improvement to me

Reviewed-by: evils <evils@users.noreply.github.com>
