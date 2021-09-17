From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mullvad-vpn 2020.5 broken
Date: Fri, 17 Sep 2021 01:52:26 +0000
Message-ID: <91923.c921386395@nixpkgs.nixlore.dev>
In-Reply-To: <91923@nixpkgs.nixlore.dev>
References: <91923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91923#issuecomment-921386395
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This problem has reappeared for me, with exactly the same symptoms, when I run Mullvad in the current stable, which is 21.05.

A workaround (which I don't fully understand) is to completely disable my firewall using 

`networking.firewall.enable = false;`

It's not sufficient to have the firewall on with the ports recommended by Mullvad opened - that's the following ports, according to https://mullvad.net/en/help/faq/:
        TCP: 80, 443, 1401
        UDP: 53, 1194, 1195, 1196, 1197, 1300, 1301, 1302, 1303, 1400
