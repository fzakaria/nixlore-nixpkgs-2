From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use stdenvNoCC when not building
Date: Wed, 12 May 2021 15:54:22 +0000
Message-ID: <117451.c839885858@nixpkgs.nixlore.dev>
In-Reply-To: <117451@nixpkgs.nixlore.dev>
References: <117451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117451#issuecomment-839885858
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siraben I like the look of this :).

> What other things should I check?

Off the top of my head, `stdenv.cc` brings in:
 - `stdenv.cc.cc` as you say
 - `stdenv.cc.bintools`
 - `stdenv.cc.libc` the *binaries* that come with this like `ldd` can be used on their own.
