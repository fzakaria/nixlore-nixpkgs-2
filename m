From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: use clang 7 for versions older than 1.6.9
Date: Mon, 14 Feb 2022 13:52:32 +0000
Message-ID: <159969.c1039112330@nixpkgs.nixlore.dev>
In-Reply-To: <159969@nixpkgs.nixlore.dev>
References: <159969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159969#issuecomment-1039112330
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this was only a problem on linux, based on the [upstream change removing usage of pth](https://github.com/boostorg/build/pull/368/files). I'll open a PR to adjust the assertion instead.
