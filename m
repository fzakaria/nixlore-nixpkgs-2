From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etesync-dav: pull patch into flask to work with setuptools 67.5.0+
Date: Fri, 18 Aug 2023 02:17:02 +0000
Message-ID: <249847.c1683233752@nixpkgs.nixlore.dev>
In-Reply-To: <249847@nixpkgs.nixlore.dev>
References: <249847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249847#issuecomment-1683233752
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO it would be better to version up instead of the patch since upstream does not pin the flask version.
https://github.com/etesync/etesync-dav/blob/cff246c13b613755fd3b709ab3318d3ddcdd9123/setup.py#L115

I would like to hear from the package maintainers, @thyol and @Valodim.
