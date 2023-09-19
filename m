From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: stop wrapping ping with cap_net_raw
Date: Tue, 19 Sep 2023 18:07:21 +0000
Message-ID: <253764.c1726245166@nixpkgs.nixlore.dev>
In-Reply-To: <253764@nixpkgs.nixlore.dev>
References: <253764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253764#issuecomment-1726245166
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently it's implementation dependent, but in principle it does not require CAP_NET_RAW or other capabilities: https://bugzilla.redhat.com/show_bug.cgi?id=1165898#c3
