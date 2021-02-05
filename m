From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: add --no-local-copy option
Date: Fri, 05 Feb 2021 12:37:41 +0000
Message-ID: <111950.c774008072@nixpkgs.nixlore.dev>
In-Reply-To: <111950@nixpkgs.nixlore.dev>
References: <111950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111950#issuecomment-774008072
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Installation source is super slow
   The installation source is typically a USB drive, and USB drives are typically quite slow
2. Internet is much faster than (1)
   500+ Mbps broadband is not that uncommon in some places, and often faster than the USB drive
3. Installation target is much faster than (1)
   The installation target is usually an SSD, which is almost guaranteed to be faster than the USB drive.
