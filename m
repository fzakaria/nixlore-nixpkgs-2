From: "gpanders" <gpanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: allow extra Lua packages
Date: Wed, 01 Sep 2021 01:45:53 +0000
Message-ID: <136315.c909795066@nixpkgs.nixlore.dev>
In-Reply-To: <136315@nixpkgs.nixlore.dev>
References: <136315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136315#issuecomment-909795066
X-GitHub-Login: gpanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also added a `lua` attribute to `neovim-unwrapped` so that the wrapper can just use that value. This removes the need to duplicate the `lua` parameter in `all-packages.nix`.
