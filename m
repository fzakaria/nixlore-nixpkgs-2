From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang compiling assembly assumes that it is x64
Date: Wed, 25 Aug 2021 05:41:52 +0000
Message-ID: <118506.c905199959@nixpkgs.nixlore.dev>
In-Reply-To: <118506@nixpkgs.nixlore.dev>
References: <118506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118506#issuecomment-905199959
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also noticed that it will not accept any non-x86 `-march` or `-mcpu` options. Not sure where in the config this is getting disabled, because the backends are all still there.
