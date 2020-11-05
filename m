From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-resolved: fix incorrect user
Date: Thu, 05 Nov 2020 13:56:32 +0000
Message-ID: <102924.r524283445@nixpkgs.nixlore.dev>
In-Reply-To: <102924@nixpkgs.nixlore.dev>
References: <102924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102924#pullrequestreview-524283445
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Oh, I wasn't aware of this issue. I just checked the original PR (#74084), where this was already mentioned before, which I did not notice until now.
The motivation for the change was the usage of `nogroup` in those services and the need for networkd to access wireguard keys via group permissions.

Thank you for fixing it :+1:

Reviewed-by: WilliButz <WilliButz@users.noreply.github.com>
