From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [tor-browser] Proxy server refusing connections
Date: Sun, 05 Mar 2023 22:06:10 +0000
Message-ID: <219750.c1455221263@nixpkgs.nixlore.dev>
In-Reply-To: <219750@nixpkgs.nixlore.dev>
References: <219750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219750#issuecomment-1455221263
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When you try to visit a website after being shown the big red error message your get the error message

The red error message indicates that Tor cannot find the tor socket. Everything else is bound to not work unless it goes over the normal internet.

Please see https://github.com/NixOS/nixpkgs/pull/205463#issuecomment-1345749870 and https://github.com/NixOS/nixpkgs/pull/205463#issuecomment-1436064480 for the underlying problem  and please check if the firefox setting points to the right socket file.
