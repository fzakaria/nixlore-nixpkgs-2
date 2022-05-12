From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] modemmanager: 1.18.6 -> 1.18.10
Date: Thu, 12 May 2022 21:05:52 +0000
Message-ID: <172742.c1125422972@nixpkgs.nixlore.dev>
In-Reply-To: <172742@nixpkgs.nixlore.dev>
References: <172742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172742#issuecomment-1125422972
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, what does this mean for us:

>   * A new connection status dispatcher setup is provided, where users can provide custom scripts that will be called on bearer connect/disconnect events. This dispatcher will make the netifd integration in openwrt work much better, as we'll be able to report network-initiated disconnections cleanly to netifd.
> 
>     There are no default connection status dispatcher scripts installed, but it's suggested distributions make sure the following directories exist:
>       - ${sysconfdir}/ModemManager/connection.d/
>       - ${libdir}/ModemManager/connection.d/
