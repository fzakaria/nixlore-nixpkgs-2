From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Pop, object system with multiple-inheritance for nix
Date: Fri, 08 Dec 2023 01:53:14 +0000
Message-ID: <116275.c1846434622@nixpkgs.nixlore.dev>
In-Reply-To: <116275@nixpkgs.nixlore.dev>
References: <116275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116275#issuecomment-1846434622
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to ensure that P occurs after Q,
(1) you can have Q inherit from P, or
(2) you can have some other class R inherit from Q and P in this order.
Problem solved, thanks to C3! R is your "virtual node" in this case. That's *exactly* what C3 is for.
