From: "jul1u5" <jul1u5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-language-server: nuked references to GHC causes hlint plugin to fail
Date: Sat, 23 Jan 2021 00:01:05 +0000
Message-ID: <107098.c765785087@nixpkgs.nixlore.dev>
In-Reply-To: <107098@nixpkgs.nixlore.dev>
References: <107098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107098#issuecomment-765785087
X-GitHub-Login: jul1u5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can close this. The culprit was that I didn't know about the `NIX_GHC...` env variables.

Also, the upstream issue seems to be fixed: https://github.com/haskell/haskell-language-server/pull/1225.
