From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: 0.8.3 -> 0.9.0
Date: Fri, 07 Apr 2023 13:17:53 +0000
Message-ID: <225152.c1500282160@nixpkgs.nixlore.dev>
In-Reply-To: <225152@nixpkgs.nixlore.dev>
References: <225152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225152#issuecomment-1500282160
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dependencies are listed here https://github.com/neovim/neovim/blob/56e4d79b280b2da1c8d9705d2f300cd93e955f53/cmake.deps/CMakeLists.txt#L135 . Note the treesitter grammars that should be installed along with neovim. For now it's not a problem if they are not installed but it will be in a future release.
