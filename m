From: "martiert" <martiert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: Support defining the zone file using nix expressions
Date: Tue, 14 Mar 2023 07:57:20 +0000
Message-ID: <221120.c1467582675@nixpkgs.nixlore.dev>
In-Reply-To: <221120@nixpkgs.nixlore.dev>
References: <221120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221120#issuecomment-1467582675
X-GitHub-Login: martiert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense. I think the easiest and best path would be to integrate the library as a whole then, as it supports a lot more of the DNS entries. I can see if kirelagin wants to upstream it, or has anything against someone else (me) doing that work.

And then we can ignore this PR
