From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] btcpayserver: 1.7.2 -> 1.7.3
Date: Sat, 24 Dec 2022 13:48:57 +0000
Message-ID: <207414.c1364533167@nixpkgs.nixlore.dev>
In-Reply-To: <207414@nixpkgs.nixlore.dev>
References: <207414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207414#issuecomment-1364533167
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @prusnak #207450 should do it.

Cherry-picked the change from PR #207450 into this PR (as 5c924eeb218d3ef056dace189044fd08d02c0549). Thanks @corngood!

@nixbitcoin Can you still comment on whether it's necessary to add `"/p:Configuration="Altcoins-Release"` when generating the dependencies? It does seem to me that this is not required and `btcpayserver.override { altcoinSupport = true; }'` still builds successfully.

Edit: added `btcpayserver-altcoins` alias in 74d2a81
