From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wsl-vpnkit: init at 0.4.1
Date: Wed, 12 Jul 2023 09:34:45 +0000
Message-ID: <238702.c1632175773@nixpkgs.nixlore.dev>
In-Reply-To: <238702@nixpkgs.nixlore.dev>
References: <238702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238702#issuecomment-1632175773
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 This is ready for another pass, in the meantime I fixed the following things:
- The gvproxy changed the name of the "vm" binary in the new version tracked by nixpkgs, so updated that
- Fix ping/iptables binary resolution, found out that they were not sufficient when running as a systemd unit

I guess the only open question is regarding the gvproxy windows executable should be an option or go to the top-level. I am not sure who knows could decide such a thing. Personally I know no other use case for it at this point.
