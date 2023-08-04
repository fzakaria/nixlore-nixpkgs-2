From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: remove cc dependency on aarch64-darwin
Date: Fri, 04 Aug 2023 21:18:40 +0000
Message-ID: <247164.c1666190556@nixpkgs.nixlore.dev>
In-Reply-To: <247164@nixpkgs.nixlore.dev>
References: <247164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247164#issuecomment-1666190556
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That failure also occurs on `master`. Something to be looked at separately, but worth doing.

@ofborg build makeBinaryWrapper makeBinaryWrapper.tests
