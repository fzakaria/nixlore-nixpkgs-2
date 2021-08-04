From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs 16.6 fails to build on darwin
Date: Wed, 04 Aug 2021 12:57:10 +0000
Message-ID: <132533.c892634830@nixpkgs.nixlore.dev>
In-Reply-To: <132533@nixpkgs.nixlore.dev>
References: <132533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132533#issuecomment-892634830
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an issue that was opened on nodejs for this actually
https://github.com/nodejs/node/issues/39584

it basically says that this requires xcode 11 to build.

I noticed we are using xcbuild which is read only at this point. I wonder if it's just a matter of updating to the latest os version. I will try that this weekend.
