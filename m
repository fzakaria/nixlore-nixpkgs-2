From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] prometheus-dmarc-exporter: don't use poetry2nix
Date: Fri, 27 May 2022 18:17:56 +0000
Message-ID: <174804.c1139912644@nixpkgs.nixlore.dev>
In-Reply-To: <174804@nixpkgs.nixlore.dev>
References: <174804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174804#issuecomment-1139912644
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> creates more load for Hydra and uses more disk space

Marginally so, but sure.
I do wonder how much extra Hydra load and disk space the regular python nixpkgs development workflow adds though. I'd wager a whole lot more.

> delays security updates

How does this delay security updates exactly?

> negates the intermediate step of distro maintainers vetting software

I would argue that this is already not happening and therefore a moot argument.


But I think the biggest argument in favour of keeping such approaches around is developer time and correctness.
With these types of overrides https://github.com/NixOS/nixpkgs/pull/174804/files#diff-33ee5643df27fb56c964dcde0e3b5a50ce360c14eaae09efa1c9f62e9247a7fcR24-R28 you're sacrificing correctness in a very hacky and questionable manner.
