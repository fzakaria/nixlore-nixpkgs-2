From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx(Mainline|Quic): 1.25.0
Date: Tue, 23 May 2023 16:51:30 +0000
Message-ID: <233646.c1559816891@nixpkgs.nixlore.dev>
In-Reply-To: <233646@nixpkgs.nixlore.dev>
References: <233646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233646#issuecomment-1559816891
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> considering it's mainline now and h3 is no longer experimental, would it make sense to build the http3 module by default?

Then have to use quictls instead of openssl in nginxMainline. And then in nginxStable version as well.
