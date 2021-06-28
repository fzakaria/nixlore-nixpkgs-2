From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] volk: 2.4.1 -> 2.5.0
Date: Mon, 28 Jun 2021 18:45:15 +0000
Message-ID: <128494.c869929839@nixpkgs.nixlore.dev>
In-Reply-To: <128494@nixpkgs.nixlore.dev>
References: <128494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128494#issuecomment-869929839
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `stdenv.isDarwin` or `!stdenv.isDarwin`? Using `stdenv.isDarwin` won't cause any effect on darwin (but it will on linux)

Yes, it should be `!stdenv.isDarwin` :) I was mistaken.
