From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 85: tor-0.4.3.5: 1 advisory [6.5]
Date: Thu, 18 Jun 2020 16:49:47 +0000
Message-ID: <91018.c646164501@nixpkgs.nixlore.dev>
In-Reply-To: <91018@nixpkgs.nixlore.dev>
References: <91018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91018#issuecomment-646164501
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This CVE affects the Tor browser, not Tor, and is likely already fixed.

> Tor Browser before 7.0.9 on macOS and Linux allows remote attackers to bypass the intended anonymity feature and discover a client IP address via vectors involving a crafted web site that leverages file:// mishandling in Firefox, aka TorMoil. NOTE: Tails is unaffected. 

https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2017-16541
