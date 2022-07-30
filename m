From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Bind mount for /etc/resolv.conf fails often
Date: Sat, 30 Jul 2022 00:54:49 +0000
Message-ID: <126234.c1200053474@nixpkgs.nixlore.dev>
In-Reply-To: <126234@nixpkgs.nixlore.dev>
References: <126234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126234#issuecomment-1200053474
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm @zhaofengli's observations with `services.resolved.enable = true;`.
