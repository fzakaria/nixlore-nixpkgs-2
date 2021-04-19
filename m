From: "HexF" <HexF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrading to Linux Kernel 5.10 destroys performance
Date: Mon, 19 Apr 2021 03:48:38 +0000
Message-ID: <119842.c822146177@nixpkgs.nixlore.dev>
In-Reply-To: <119842@nixpkgs.nixlore.dev>
References: <119842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119842#issuecomment-822146177
X-GitHub-Login: HexF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From discussion in the discord, I ran `cat /proc/cpuinfo | grep MHz` on both 5.4 and 5.10:
* 5.4, under load gave roughly 4GHz
* 5.10, under load gave 700MHz
