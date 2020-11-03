From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode.fhs: add buildFHSUserEnv wrapped version
Date: Tue, 03 Nov 2020 01:51:44 +0000
Message-ID: <99968.c720858425@nixpkgs.nixlore.dev>
In-Reply-To: <99968@nixpkgs.nixlore.dev>
References: <99968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99968#issuecomment-720858425
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I open VS Code after switching I get a popup about Git not being found and the terminal is using a basic ZSH instead of my normal powerline goodies, aliases, etc. FYI I do have a number of VSC Extension installed via home-manager.
>
do you mind displaying your zsh related `/etc/` files?

to get bash working, i had to ro-bind `/etc/bashrc` into the chroot'd environment.
