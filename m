From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-language-server: init at 0.1.0.0
Date: Wed, 24 Jun 2020 18:38:35 +0000
Message-ID: <91279.c648996030@nixpkgs.nixlore.dev>
In-Reply-To: <91279@nixpkgs.nixlore.dev>
References: <91279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91279#issuecomment-648996030
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can‘t say that I have encountered this one before.

I mean the general issue is the difference between cabal v1-build (which uses dist) and cabal v2-build (which uses dist-newstyle). So maybe you can fix this by using `./Setup v2-build` or something?
