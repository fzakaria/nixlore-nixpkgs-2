From: "andyrichardson" <andyrichardson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.hashicorp.terraform: Init at 2.3.0
Date: Mon, 25 Jan 2021 10:23:45 +0000
Message-ID: <110505.c766713319@nixpkgs.nixlore.dev>
In-Reply-To: <110505@nixpkgs.nixlore.dev>
References: <110505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110505#issuecomment-766713319
X-GitHub-Login: andyrichardson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rhoriguchi thanks for helping out on this!

> What you are missing is the Terraform Language Server

When users typically install the package to VSCode (without nix) it also doesn't install the language server, no?

While the plugin can optionally integrate with a system-level language server, I'm unsure why it would be required as a build dependency?
