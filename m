From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.hashicorp.terraform: Init at 2.3.0
Date: Sat, 23 Jan 2021 00:58:05 +0000
Message-ID: <110505.c765804935@nixpkgs.nixlore.dev>
In-Reply-To: <110505@nixpkgs.nixlore.dev>
References: <110505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110505#issuecomment-765804935
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this as well but the extension won't really run correctly if you just build it as an extension with no `buildInputs`. What you are missing is the [Terraform Language Server](https://github.com/hashicorp/terraform-ls) Nix has a [package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/misc/terraform-ls/default.nix) for it. 

The syntax highlighting does work but the language features do not and you get an error every time you open VS Code.

![image](https://user-images.githubusercontent.com/6047658/105563320-f4f40680-5d1d-11eb-9c14-26cc16153d22.png)
