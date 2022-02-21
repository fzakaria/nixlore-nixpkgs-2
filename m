From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot see iptables masquerade rule set by systemd since 21.11
Date: Mon, 21 Feb 2022 17:05:53 +0000
Message-ID: <156041.c1047081350@nixpkgs.nixlore.dev>
In-Reply-To: <156041@nixpkgs.nixlore.dev>
References: <156041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156041#issuecomment-1047081350
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmh, I'm also a bit baffled about how to interpret `networking.nftables.enable` defaulting to false. ~It seems `networking.firewall.enable` and `networking.nftables.enable` are mutually exclusive, but since we now configure nftables in other places, the firewall module is just broken?~
