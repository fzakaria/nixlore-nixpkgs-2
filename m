From: "linuxissuper" <linuxissuper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtool: init at 0.12.0
Date: Mon, 15 May 2023 18:48:28 +0000
Message-ID: <226460.c1548379120@nixpkgs.nixlore.dev>
In-Reply-To: <226460@nixpkgs.nixlore.dev>
References: <226460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226460#issuecomment-1548379120
X-GitHub-Login: linuxissuper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build` itself never throws an error  
but with `nix-build -A dtool` in nixpkgs root, and then running `./result/bin/dtool usage` I get the same error you mentioned:  
`zsh: segmentation fault (core dumped)  ./result/bin/dtool usage`   
 
according to `coredumpctl` `prettytable-rs` seems to be the problem   
but I don't know why
