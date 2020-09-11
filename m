From: "jeff-hykin" <jeff-hykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: enable videoio on darwin
Date: Fri, 11 Sep 2020 17:44:39 +0000
Message-ID: <97633.c691228291@nixpkgs.nixlore.dev>
In-Reply-To: <97633@nixpkgs.nixlore.dev>
References: <97633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97633#issuecomment-691228291
X-GitHub-Login: jeff-hykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'm happy too. I might need to wait till next week since I'm got deadlines atm.

~Something that might slow it down a bit more is, I'm not sure how point nix towards a specific branch/commit. So advice on that would be appreciated, but I can probably figure it out with the docs if needed. I have to learn it anyways for a separate nix issue.~

Edit: Ah looks like you already mentioned how in the issue post 
`nix-shell -I nixpkgs=/path/to/local/nixpkgs -p opencv4`
