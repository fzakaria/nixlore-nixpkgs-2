From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails due to wg-quick
Date: Tue, 25 Apr 2023 15:31:46 +0000
Message-ID: <228055.c1522006040@nixpkgs.nixlore.dev>
In-Reply-To: <228055@nixpkgs.nixlore.dev>
References: <228055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228055#issuecomment-1522006040
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. I waited until this had been a reproducible issue for a couple weeks, happened again after I'd manually resolved it a time or two with an `ip link del` and the problem returned, and happened with both `nixops deploy` and `nixos-rebuild switch`. But of course as soon as I post the issue, it seems to be working again. I'll close for now, if it comes back I'll try manually running the `wg-quick down` step, and re-open if needed. Thanks for your reply!
