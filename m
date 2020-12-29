From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptraf-ng: 1.1.4 -> 1.2.1
Date: Tue, 29 Dec 2020 14:23:06 +0000
Message-ID: <107793.r559554174@nixpkgs.nixlore.dev>
In-Reply-To: <107793@nixpkgs.nixlore.dev>
References: <107793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107793#pullrequestreview-559554174
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like files end up in `$out/homeless-shelter/`

```
[nix-shell:~/.cache/nixpkgs-review/pr-107793]$ find results/iptraf-ng/
results/iptraf-ng/
results/iptraf-ng/homeless-shelter
results/iptraf-ng/homeless-shelter/share
results/iptraf-ng/homeless-shelter/share/man
results/iptraf-ng/homeless-shelter/share/man/man8
results/iptraf-ng/homeless-shelter/share/man/man8/iptraf-ng.8
results/iptraf-ng/homeless-shelter/sbin
results/iptraf-ng/homeless-shelter/sbin/iptraf-ng

```
