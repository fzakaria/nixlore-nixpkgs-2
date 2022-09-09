From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/*: deprecate docbook option docs
Date: Fri, 09 Sep 2022 20:09:15 +0000
Message-ID: <189318.c1242413669@nixpkgs.nixlore.dev>
In-Reply-To: <189318@nixpkgs.nixlore.dev>
References: <189318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189318#issuecomment-1242413669
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discussed this with @pennae on Matrix [here](https://matrix.to/#/!kjdutkOsheZdjqYmqp:nixos.org/$QozPn7j3i42kZ0bz0Y75sAl3AIoDQdpce7IIB_AP77Q), we concluded that `allowDocbook` was okay, for now both `true` and `false` values use the docbook render pipeline, but when markdown pipeline support is added, setting `allowDocbook = false` can use that one instead to speed up the doc build.
