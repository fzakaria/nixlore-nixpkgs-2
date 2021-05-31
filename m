From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lowdown: fix aarch64-darwin by removing deprecated sandbox
Date: Mon, 31 May 2021 06:48:29 +0000
Message-ID: <125004.c851237091@nixpkgs.nixlore.dev>
In-Reply-To: <125004@nixpkgs.nixlore.dev>
References: <125004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125004#issuecomment-851237091
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl you're fast! but I added there as well $out/bin to the postInstall check, it doesn't find the binary without some help it seems.
