From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim with ctrlp plugin unable to read/write temporary files
Date: Sat, 05 Nov 2022 03:20:24 +0000
Message-ID: <174420.c1304389571@nixpkgs.nixlore.dev>
In-Reply-To: <174420@nixpkgs.nixlore.dev>
References: <174420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174420#issuecomment-1304389571
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not just because I'm running through home-manager or with other plugins. I've stripped away both of those and gone with this added to my environment.systemPackages. It still exhibits the same behavior and error messages when invoking through the "vim-better" command it generates.

```
		(vim_configurable.customize {
			name = "vim-better";
			vimrcConfig.packages.myVimPackage = with pkgs.vimPlugins; {
				start = [ fzf-vim ];
			};
		})
```
