From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry-plugin-up: init at 0.2.1
Date: Wed, 01 Feb 2023 06:51:42 +0000
Message-ID: <211231.r1251865760@nixpkgs.nixlore.dev>
In-Reply-To: <211231@nixpkgs.nixlore.dev>
References: <211231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211231#pullrequestreview-1251865760
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is more complicated than it needs to be. I don't see why one type of wrapping shouldn't suffice and I'm not fond of the `$PYTHONPATH` hackery.
Thus I tried to achieve the same thing just using `overridePythonAttrs` and thought that it's maybe a good idea to put the actual expression for poetry in a separate file `unwrapped.nix`. See https://github.com/NixOS/nixpkgs/pull/213914 for my suggestion.
