From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTest: pass attrs via simpleTest/makeTest
Date: Wed, 05 Jul 2023 14:06:54 +0000
Message-ID: <241676.c1621832845@nixpkgs.nixlore.dev>
In-Reply-To: <241676@nixpkgs.nixlore.dev>
References: <241676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241676#issuecomment-1621832845
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@m1-s I smell an antipattern here. Plz switch to runNixOSTest, as @roberth suggested.
