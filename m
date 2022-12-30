From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: 0.8.1 -> 0.8.2
Date: Fri, 30 Dec 2022 12:42:58 +0000
Message-ID: <208344.c1367899839@nixpkgs.nixlore.dev>
In-Reply-To: <208344@nixpkgs.nixlore.dev>
References: <208344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208344#issuecomment-1367899839
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to work well enough. Unrelated to PR but the number of rebuild is annoying, it's due toVimPlugin unconditionnally adding `neovimRequireCheckHook` . Adding the hook only when `nvimRequireCheck` is set would reduce that.
