From: "avanov" <avanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.compiler.ghcjs has broken
Date: Sun, 22 Jan 2023 00:22:56 +0000
Message-ID: <208812.c1399364849@nixpkgs.nixlore.dev>
In-Reply-To: <208812@nixpkgs.nixlore.dev>
References: <208812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208812#issuecomment-1399364849
X-GitHub-Login: avanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The documentation for that function is lacking, and the length checking of the JS expression was introduced about 10 years ago and it's not clear right now why `"Expression FFI patterns can only be used for synchronous FFI imports with result size 0 or 1"` should be a limit for a Int64 return value. Otherwise the function doesn't look particularly tricky to fix.
