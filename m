From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go, buildGoModule, buildGoPackage: default to 1.20
Date: Tue, 31 Jan 2023 02:47:55 +0000
Message-ID: <208706.c1409663507@nixpkgs.nixlore.dev>
In-Reply-To: <208706@nixpkgs.nixlore.dev>
References: <208706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208706#issuecomment-1409663507
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should go to staging.

When it is ready to be merged it will go to staging.
____

cc @NixOS/golang

Seems vendor hashes are stable this time which makes for a nice change, only need to deal with broken builds and nixosTests.

Like usual will probably end up waiting for 1.20.1 before moving forward with this to try and avoid any potential problems but we'll see what 1.20 is like.
