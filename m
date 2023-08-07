From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problems with tailscale and MagicDNS
Date: Mon, 07 Aug 2023 20:21:39 +0000
Message-ID: <247377.c1668519414@nixpkgs.nixlore.dev>
In-Reply-To: <247377@nixpkgs.nixlore.dev>
References: <247377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247377#issuecomment-1668519414
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

headscale search domains are defined by [`services.headscale.settings.dns_config.domains`](https://search.nixos.org/options?channel=unstable&show=services.headscale.settings.dns_config.domains&from=0&size=50&sort=relevance&type=packages&query=headscale) and I don't have that set, let me give that a try.

Regarding testing, I've just been testing by trying to access the hostnames in Firefox and trying to SSH in.
