From: "micaplush" <micaplush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Networkmanager lauch dnsmasq frequently after updated to 22.05
Date: Sat, 18 Jun 2022 07:01:58 +0000
Message-ID: <176554.c1159379248@nixpkgs.nixlore.dev>
In-Reply-To: <176554@nixpkgs.nixlore.dev>
References: <176554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176554#issuecomment-1159379248
X-GitHub-Login: micaplush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case you're still experiencing that error: I've had similar problems when I accidentally configured DHCP both via NetworkManager and the `useDHCP` options. Have you tried setting `networking.useDHCP` to `false`? (Just the global option, not the interface-specific ones.) It looks like that's commented out in your config so it should default to `true`.
