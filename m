From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot not installing on unstable
Date: Sat, 22 Jan 2022 03:01:02 +0000
Message-ID: <156121.c1019026454@nixpkgs.nixlore.dev>
In-Reply-To: <156121@nixpkgs.nixlore.dev>
References: <156121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156121#issuecomment-1019026454
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Observation, it says:
`could not find any previously installed systemd-boot, installing.`

but then runs `bootctl update` instead of `bootctl install` (not sure if update is meant to be idempotent and usable as install or not.... ?)
