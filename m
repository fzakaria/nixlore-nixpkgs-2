From: "twitchyliquid64" <twitchyliquid64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problems with tailscale and MagicDNS
Date: Mon, 07 Aug 2023 18:58:17 +0000
Message-ID: <247377.c1668423541@nixpkgs.nixlore.dev>
In-Reply-To: <247377@nixpkgs.nixlore.dev>
References: <247377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247377#issuecomment-1668423541
X-GitHub-Login: twitchyliquid64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but for some reason MagicDNS is only working for fully-qualified tailnet domain names, not hostnames

Did you configure the search domains in Tailscales admin panel? (no idea how to do that on headscale)

Also confirming you are testing using `nslookup` or the browser instead of something like `dig` (which doesnt support the shortcut hostnames using search domains thing) ?
