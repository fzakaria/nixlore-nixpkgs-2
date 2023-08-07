From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problems with tailscale and MagicDNS
Date: Mon, 07 Aug 2023 18:56:07 +0000
Message-ID: <247377.c1668420953@nixpkgs.nixlore.dev>
In-Reply-To: <247377@nixpkgs.nixlore.dev>
References: <247377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247377#issuecomment-1668420953
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, enabling `networking.resolvconf` fixed the issue, but for some reason MagicDNS is only working for fully-qualified tailnet domain names, not hostnames. Any ideas why? Thanks for the help!
