From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell-language-server: make linking configureable in wrapper
Date: Thu, 02 Jun 2022 21:21:22 +0000
Message-ID: <158669.c1145353258@nixpkgs.nixlore.dev>
In-Reply-To: <158669@nixpkgs.nixlore.dev>
References: <158669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158669#issuecomment-1145353258
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well then we should disable pulling in 4 GHCs by default?
I’d rather users notice, that they don‘t have the right hls and go to the docs and find out how to install the correct one, than having a weird cornercase failure.
