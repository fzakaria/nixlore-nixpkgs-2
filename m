From: "kcalvinalvin" <kcalvinalvin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add btcpayserver
Date: Tue, 08 Sep 2020 17:52:36 +0000
Message-ID: <95104.c689038978@nixpkgs.nixlore.dev>
In-Reply-To: <95104@nixpkgs.nixlore.dev>
References: <95104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95104#issuecomment-689038978
X-GitHub-Login: kcalvinalvin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nixbitcoin I am also getting the same issue. Was able to fix the issue by reverting the ```installPhase``` back to the one I have right now.

In the btcpayserver repo, they just have a [3 line shell script](https://github.com/btcpayserver/btcpayserver/blob/master/run.sh) which I just copied. I think this should just be followed?
