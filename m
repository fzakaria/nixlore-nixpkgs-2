From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to put NixOS on BTRFS Root on Raspberry Pi?
Date: Fri, 29 Apr 2022 15:03:03 +0000
Message-ID: <133435.c1113424563@nixpkgs.nixlore.dev>
In-Reply-To: <133435@nixpkgs.nixlore.dev>
References: <133435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133435#issuecomment-1113424563
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still working on this.

It works if I `nixos-install` and `nixos-rebuild --upgrade switch` on a non-compressed BTRFS and then add compression later. Not sure why the difference.
