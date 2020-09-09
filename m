From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add btcpayserver
Date: Wed, 09 Sep 2020 13:11:25 +0000
Message-ID: <95104.r484991684@nixpkgs.nixlore.dev>
In-Reply-To: <95104@nixpkgs.nixlore.dev>
References: <95104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95104#pullrequestreview-484991684
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Sorry for not testing the HTTP server. I've filed an [upstream bug report](https://github.com/btcpayserver/btcpayserver/issues/1894).

@kcalvinalvin, please add [these changes](https://github.com/erikarvstedt/nixpkgs/commits/add-btcpayserver-fix). They work around the build bug while keeping the reduced output size (89M for btcpayserver) of the `dotnet publish` approach.
