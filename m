From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iptables: crashes on nft conntrack rules: "double free detected"
Date: Sat, 02 Jul 2022 08:04:30 +0000
Message-ID: <175684.c1172857639@nixpkgs.nixlore.dev>
In-Reply-To: <175684@nixpkgs.nixlore.dev>
References: <175684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175684#issuecomment-1172857639
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Workaround: apply an [upstream patch](https://git.netfilter.org/iptables/commit/?id=4318961230bce82958df82b57f1796143bf2f421), so iptables would correctly handle such issues:

AFAICS that patch has already made it into iptables 1.8.8, so should be on nixos-unstable now (#173114 https://nixpk.gs/pr-tracker.html?pr=173114), so perhaps with that we could consider this issue 'solved'?
