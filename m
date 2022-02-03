From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd-confinement: Fix with services using restrictive UMasks
Date: Thu, 03 Feb 2022 03:19:16 +0000
Message-ID: <147639.c1028564794@nixpkgs.nixlore.dev>
In-Reply-To: <147639@nixpkgs.nixlore.dev>
References: <147639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147639#issuecomment-1028564794
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for confirming! The question was more about do we want it or not, but given the other fixes I'd guess we would.
What would the path be for a minor update?  assuming it doesn't need to go through staging, master > release-21.11 branch? or straight to release-21.11 branch? (but then 21.11 would be ahead of master until 250 gets in...)
