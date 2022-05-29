From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rfkill: blocked/unblocked status is not persisted across reboots
Date: Sun, 29 May 2022 20:01:22 +0000
Message-ID: <175347.c1140515672@nixpkgs.nixlore.dev>
In-Reply-To: <175347@nixpkgs.nixlore.dev>
References: <175347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175347#issuecomment-1140515672
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually this appears to have more to do with me testing other things and devices changing identifiers between different kernels. After a further round of testing here, I'm seeing /var/lib/systemd/rfkill values being persisted across reboots AND applied, even on my non-network-manager box.
