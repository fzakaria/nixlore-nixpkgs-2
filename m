From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zephyr-sdk: init at 0.16.1
Date: Mon, 18 Sep 2023 10:57:44 +0000
Message-ID: <255017.c1723178370@nixpkgs.nixlore.dev>
In-Reply-To: <255017@nixpkgs.nixlore.dev>
References: <255017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255017#issuecomment-1723178370
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if this is a bad idea, but since this derivation only really downloads and then unpacks something (and it takes quite a while to unpack, at least on my machine ...), is it worth it to exclude this from builds somehow?
