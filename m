From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wrap neovim but without its configuration file
Date: Fri, 23 Oct 2020 18:31:52 +0000
Message-ID: <101265.c715506378@nixpkgs.nixlore.dev>
In-Reply-To: <101265@nixpkgs.nixlore.dev>
References: <101265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101265#issuecomment-715506378
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here I've provided an home-manager example on how to use it to generate ~/.config/nvim/init.vim https://github.com/teto/home-manager/blob/8509c5821acc2cb5c83d65af68dc7c74579700ee/modules/programs/neovim.nix#L260 .

Next step (in other PRs) would be to replace the opaque `configure` by some more descriptive fields. I would like to pass a list of plugins (with their respective config) as is done in home-manager: it's pretty convenient.
Once the makeNeovimConfig stabilizes, we could deprecate the old wrapper (or not ^^).
