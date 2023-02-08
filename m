From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptodev: unpin kernel
Date: Wed, 08 Feb 2023 09:00:54 +0000
Message-ID: <215274.c1422254189@nixpkgs.nixlore.dev>
In-Reply-To: <215274@nixpkgs.nixlore.dev>
References: <215274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215274#issuecomment-1422254189
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested building `openssl` and `quicktls` with `withCryptodev`. Not sure how this interacts with different kernel version, need cryptodev users to test it out before merging.

It is already broken at master:
![image](https://user-images.githubusercontent.com/5861043/217483128-e606ae14-132f-4332-9cc1-dd8bf0d31680.png)
