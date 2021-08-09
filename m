From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Re-add ghcjs
Date: Mon, 09 Aug 2021 19:25:19 +0000
Message-ID: <133271.c895480778@nixpkgs.nixlore.dev>
In-Reply-To: <133271@nixpkgs.nixlore.dev>
References: <133271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133271#issuecomment-895480778
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Progress: I think I managed to force the correct version of `optparse-applicative` to be used: https://github.com/falsifian/nixpkgs/commit/f164d49929d60e5d2041b6a83f4ca7e69d7a67f4 . Now the problem is `wai-app-static` isn't happy with `optparse-applicative < 0.16`, so no version can satisfy everyone.
