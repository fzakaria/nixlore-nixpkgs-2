From: "KarolisL" <KarolisL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using Docker on AWS EC2 breaks EC2 metadata route because of DHCP
Date: Fri, 05 Nov 2021 20:17:00 +0000
Message-ID: <109389.c962193723@nixpkgs.nixlore.dev>
In-Reply-To: <109389@nixpkgs.nixlore.dev>
References: <109389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109389#issuecomment-962193723
X-GitHub-Login: KarolisL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spent almost a day trying to find the root cause. DNS would become unreachable around 10sec after container startup on GCE.

edit: I support @ius suggestion, at least on cloud images.
