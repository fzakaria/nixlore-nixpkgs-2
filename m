From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] go: upgrade bootstrap to 1.18
Date: Mon, 10 Jul 2023 23:45:40 +0000
Message-ID: <241776.c1629881843@nixpkgs.nixlore.dev>
In-Reply-To: <241776@nixpkgs.nixlore.dev>
References: <241776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241776#issuecomment-1629881843
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also wanted to change bootstrap version but I stopped after reading  https://github.com/golang/go/issues/44505

it contains reasoning for not adopting 1.18 as bootstrap for 1.20

also current master still uses 1.17 as bootstrap
https://github.com/golang/go/blob/master/src/make.bash#L77

that being said, I don't object this PR
