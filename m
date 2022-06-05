From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitter: 2022-05-13 -> 2022-06-04
Date: Sun, 05 Jun 2022 07:32:38 +0000
Message-ID: <176279.r995983137@nixpkgs.nixlore.dev>
In-Reply-To: <176279@nixpkgs.nixlore.dev>
References: <176279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176279#pullrequestreview-995983137
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Regarding dependencies updates:
- https://github.com/karaxnim/karax/compare/fa4a2dc...5498909
- https://github.com/soasme/nim-markdown/compare/abdbe5e...a661c26
- https://github.com/guzba/zippy/compare/0.7.3...0.9.9

From my point of view we can update Nitter without updating those and it shouldn't cause problems. I am still going to open pull requests to update zippy and markdown as the changes look interesting.

---

Result of `nixpkgs-review pr 176279` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- nitter

Reviewed-by: erdnaxe <erdnaxe@users.noreply.github.com>
