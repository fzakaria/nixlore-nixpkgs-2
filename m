From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: add no-channel check
Date: Sat, 16 Jan 2021 19:39:32 +0000
Message-ID: <109543.c761621323@nixpkgs.nixlore.dev>
In-Reply-To: <109543@nixpkgs.nixlore.dev>
References: <109543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109543#issuecomment-761621323
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/ofborg/pull/546 does similar to this with `ofborg` but I think this is better as we can "require" it which isn't possible with the `ofborg` check.

Being able to "require" `ofborg` checks has been mentioned previously but AFAIK there hasn't been anything since https://github.com/NixOS/nixpkgs/pull/87853#issuecomment-632677285.
