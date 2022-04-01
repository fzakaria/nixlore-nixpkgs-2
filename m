From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] haskellPackages: update stackage and hackage
Date: Fri, 01 Apr 2022 15:10:21 +0000
Message-ID: <166460.c1086019390@nixpkgs.nixlore.dev>
In-Reply-To: <166460@nixpkgs.nixlore.dev>
References: <166460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166460#issuecomment-1086019390
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so we'd get 3 changes done in one rebuild.

Not sure if this is practical without merging into staging-next. Otherwise, you'd have to inhibit builds on master, which seems tricky and requires a timely merge of haskell-updates. Maybe we'd better keep it simple, but it's your call, as you have experience running `haskell-updates`.
