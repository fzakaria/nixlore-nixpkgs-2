From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: build from source
Date: Thu, 09 Jun 2022 11:17:50 +0000
Message-ID: <176998.c1150994829@nixpkgs.nixlore.dev>
In-Reply-To: <176998@nixpkgs.nixlore.dev>
References: <176998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176998#issuecomment-1150994829
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * This means that purescript can't easily be used as a Haskell library dependency for another Haskell package (like `purenix` for example).

Purenix and purescript-native are next on my list.

I don't think we really want random Haskell libraries depending on this custom purescript-tracking-`haskellPackages` rather than the broader-ecosystem-tracking-`haskellPackages`.  As the purescript developers say, their project is mainly an executable and only incidentally a library.
