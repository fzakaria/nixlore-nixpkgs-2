From: "wbadart" <wbadart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.neuron-vim: ihsanturk/neuron.vim -> fiatjaf/neuron.vim
Date: Tue, 27 Oct 2020 20:59:50 +0000
Message-ID: <101385.c717535930@nixpkgs.nixlore.dev>
In-Reply-To: <101385@nixpkgs.nixlore.dev>
References: <101385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101385#issuecomment-717535930
X-GitHub-Login: wbadart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey @SuperSandro2000, I think you'll find that the commits are a little better organized now. The first one, 6ec7ee1f8769bb6c0a91038ae4d0a125af7906a8, just contains the results of `update.py` with no modifications to the plugin list. The next one, 4df3812, is the result of `update.py --add fiatjaf/neuron.vim` and only includes the addition to the generated nix expression and `vim-plugin-names` list. Finally, b628bb8 de-dupes the `neuron-vim` entry by removing the unmaintained plugin from the plugin list and generated nix expression.
