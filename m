From: "NicolasDorier" <NicolasDorier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btcpayserver: 1.3.7 -> 1.4.3
Date: Sun, 06 Feb 2022 05:23:43 +0000
Message-ID: <157707.c1030755045@nixpkgs.nixlore.dev>
In-Reply-To: <157707@nixpkgs.nixlore.dev>
References: <157707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157707#issuecomment-1030755045
X-GitHub-Login: NicolasDorier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTCPayServer doesn't build altcoins support by default, so you need to build with `-C Altcoins-Release`, not `-C Release`. I will make a commit to make the error more user friendly though.

I would advise to make two package if possible. Altcoins support is less reliable and bigger attack surface, while most users don't care about them.
