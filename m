From: "MaxHearnden" <MaxHearnden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vimPlugins.haskell-tools-nvim
Date: Fri, 02 Jun 2023 22:42:49 +0000
Message-ID: <235660.c1574400999@nixpkgs.nixlore.dev>
In-Reply-To: <235660@nixpkgs.nixlore.dev>
References: <235660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235660#issuecomment-1574400999
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you run nix build `nix build -L 'github:NixOS/nixpkgs/4f53efe34b3a8877ac923b9350c874e3dcd5dc0a#vimPlugins.haskell-tools-nvim' --keep-failed` and include the contents of /tmp/**build directory**/env-vars
