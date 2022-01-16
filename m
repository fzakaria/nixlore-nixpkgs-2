From: "anttisoikkeli" <anttisoikkeli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/roon-server: open TCP ports 9330-9332 in firewall
Date: Sun, 16 Jan 2022 19:16:40 +0000
Message-ID: <154180.c1013935251@nixpkgs.nixlore.dev>
In-Reply-To: <154180@nixpkgs.nixlore.dev>
References: <154180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154180#issuecomment-1013935251
X-GitHub-Login: anttisoikkeli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And confirmed, this fixes the problem.

The reason I didn't get it working earlier from config:

I was using:
```
nixpkgs.config.networking.firewall.allowedTCPPortRanges
```
While I should had been using:
```
networking.firewall.allowedTCPPortRanges
```
