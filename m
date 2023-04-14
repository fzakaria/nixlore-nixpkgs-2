From: "ahen666" <ahen666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [tor-browser] Proxy server refusing connections
Date: Fri, 14 Apr 2023 04:42:51 +0000
Message-ID: <219750.c1507916301@nixpkgs.nixlore.dev>
In-Reply-To: <219750@nixpkgs.nixlore.dev>
References: <219750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219750#issuecomment-1507916301
X-GitHub-Login: ahen666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed. The issue is still present. Default installed value of network.proxy.socks is 127.0.0.1. Changing it to file:///run/user/1000/Tor/socks.socket resolves the problem.
