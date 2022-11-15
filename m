From: "brianmcgee" <brianmcgee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /var/lib/nixos/uid-map corrupted when using nixos-rebuild build-vm many times
Date: Tue, 15 Nov 2022 12:18:46 +0000
Message-ID: <97305.c1315233548@nixpkgs.nixlore.dev>
In-Reply-To: <97305@nixpkgs.nixlore.dev>
References: <97305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97305#issuecomment-1315233548
X-GitHub-Login: brianmcgee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a similar experience as @Melkor333 today, in the end I had to blow away `auto-subuid-map` to get things working again.
