From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] java-language-server: init at 0.2.38
Date: Mon, 02 Aug 2021 17:39:46 +0000
Message-ID: <131262.c891209989@nixpkgs.nixlore.dev>
In-Reply-To: <131262@nixpkgs.nixlore.dev>
References: <131262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131262#issuecomment-891209989
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@houstdav000 @winston0410 Would you mind testing the derivation in your editor of choice? It works for me on neovim (with lspconfig) on nixos but I dont know if I may have missed something.

All you would have to do is copy the `java-language-server/default.nix` to some location in your configuration and then add `environment.systemPackages = [(pkgs.callPackage ./path/to/file {})]` to your configuration. You can of course add it to a `shell.nix` too but this is just an example.

By default, there is an executable called `java-language-server` (which in turn calls dist/lang_server_{platform}.sh) on your path. 

Thanks
