From: "nodu" <nodu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nordvpn: init at 3.15.5
Date: Thu, 16 Nov 2023 15:46:22 +0000
Message-ID: <220616.c1814719311@nixpkgs.nixlore.dev>
In-Reply-To: <220616@nixpkgs.nixlore.dev>
References: <220616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220616#issuecomment-1814719311
X-GitHub-Login: nodu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all! @LuisChDev Thanks for the effort getting this far! Any thing I can help to get this PR over the line?

I'm able to set this up locally, VPN connection seems to be working.

However, when trying to enable mesh I get the following in journalctl:
```
nordvpnd[5723]: 2023/11/16 08:39:54 [Info] adding mesh route
nordvpnd[5723]: 2023/11/16 08:39:54 [Warning] opening hosts file: open /etc/hosts: read-only file system

nordvpnd[5723]: 2023/11/16 08:39:54 [Warning] iptables modifying rule: exit status 1: iptables: Bad rule (does a matching rule exist in that chain?).

nordvpnd[5723]: 2023/11/16 08:39:54 [Info] updating mesh dns
nordvpnd[5723]: 2023/11/16 08:39:54 [Defer] opening hosts file: open /etc/hosts: read-only file system
```
