From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btcpayserver: 1.3.7 -> 1.4.3
Date: Tue, 01 Feb 2022 16:16:02 +0000
Message-ID: <157707.c1027020034@nixpkgs.nixlore.dev>
In-Reply-To: <157707@nixpkgs.nixlore.dev>
References: <157707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157707#issuecomment-1027020034
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing line `chains=btc,lbtc` from the btcpayserver config file fixes the service.
So lbct (liquid) support is broken in v1.4.2. I'd wait with the upgrade until this is fixed.
