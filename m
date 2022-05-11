From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.graphviz: 0.19.1 -> 0.20
Date: Wed, 11 May 2022 21:40:01 +0000
Message-ID: <168350.c1124319537@nixpkgs.nixlore.dev>
In-Reply-To: <168350@nixpkgs.nixlore.dev>
References: <168350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168350#issuecomment-1124319537
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure why catboost is ended up in python-modules while using python2

Thats a big no no. Thanks for catching that. After a second thought it could be alright since it is only used in nativeBuildInputs but ideally I would like to remove python2 there.
