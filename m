From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: fix build after python3Packages updates
Date: Sun, 04 Jul 2021 07:58:36 +0000
Message-ID: <129137.c873541706@nixpkgs.nixlore.dev>
In-Reply-To: <129137@nixpkgs.nixlore.dev>
References: <129137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129137#issuecomment-873541706
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'd be very happy have a fix for the collisions!
> 
> The fix is not to use `inherit pytestCheckHook` in `python-packages.nix`. But that's kinda annoying tbh.

That seems like a really big change. Yep, not doing that.

I'd like to merge as is, we can always improve later. (And I didn't completely unlock six, I just bumped it to the version that I have manually checked, so we'd get notified on the next bump.)
