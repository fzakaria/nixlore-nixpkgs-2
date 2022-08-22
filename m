From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] getdns, stubby: update 1.7.0 -> 1.7.2, 0.4.0 -> 0.4.2
Date: Mon, 22 Aug 2022 22:51:18 +0000
Message-ID: <187928.c1223286360@nixpkgs.nixlore.dev>
In-Reply-To: <187928@nixpkgs.nixlore.dev>
References: <187928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187928#issuecomment-1223286360
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worth backporting because the NixOS manual recommends using the example config which contains servers that are going away. - https://getdnsapi.net/releases/getdns-1-7-2/

> NOTE! The dnsovertls*.sinodun.com servers will retire later this month so we strongly encourage you to update the config file with the new default upstream servers and choose (uncomment) some additional servers from the list available.
