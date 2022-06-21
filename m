From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cmake: 3.22.3 -> 3.23.2
Date: Tue, 21 Jun 2022 06:56:17 +0000
Message-ID: <178206.c1161336994@nixpkgs.nixlore.dev>
In-Reply-To: <178206@nixpkgs.nixlore.dev>
References: <178206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178206#issuecomment-1161336994
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cmake: use callPackage instead of libsForQt5.callPackage

Doensn't that increase the risk of problems like https://github.com/NixOS/nixpkgs/pull/171380? Or perhaps it's equally bad, so using one or the other doesn't change the risk of library clashes?
