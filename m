From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-language-server provides its own GHC in a devshell
Date: Thu, 13 Apr 2023 07:01:27 +0000
Message-ID: <225895.c1506453195@nixpkgs.nixlore.dev>
In-Reply-To: <225895@nixpkgs.nixlore.dev>
References: <225895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225895#issuecomment-1506453195
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. I believe this is a general property of our builder, one would have to look into that to figure out if and how it could be avoided.

The recommended way to circumvent this problem is to install hls via the packages list of ghc with packages set. The toplevel hls package only has a very narrow use case.
