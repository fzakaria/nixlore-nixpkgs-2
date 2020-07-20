From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python-gyp: update with python3 support + drop python2 dependency in nss build
Date: Mon, 20 Jul 2020 18:00:13 +0000
Message-ID: <93534.c661244569@nixpkgs.nixlore.dev>
In-Reply-To: <93534@nixpkgs.nixlore.dev>
References: <93534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93534#issuecomment-661244569
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could that have been due to you not using sandboxing?

With sandboxing enabled, the sandbox complained trying to invoke `xcodebuild`, without it, MacOS complained about xcode not being installed properly.

I don't really know - I hope if ofborg builds, hydra will do so aswell. I really am not familiar enough with this architecture to judge.
