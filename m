From: "ralismark" <ralismark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox gets wrong timezone on NixOS
Date: Sat, 17 Jun 2023 04:28:34 +0000
Message-ID: <238025.c1595614801@nixpkgs.nixlore.dev>
In-Reply-To: <238025@nixpkgs.nixlore.dev>
References: <238025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238025#issuecomment-1595614801
X-GitHub-Login: ralismark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had the same issue, I noticed it from discord and facebook showing times in UTC. Setting `TZ=:/etc/localtime` also fixed this.

I suspect this is a recent (last few weeks) issue, since I feel like it was fine before. I might try bisect it later tonight.
