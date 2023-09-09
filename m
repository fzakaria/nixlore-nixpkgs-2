From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotify: refactor, use nix-update
Date: Sat, 09 Sep 2023 15:35:42 +0000
Message-ID: <253605.c1712538667@nixpkgs.nixlore.dev>
In-Reply-To: <253605@nixpkgs.nixlore.dev>
References: <253605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253605#issuecomment-1712538667
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yu-re-ka something is wrong with `gotify-server.ui`, I get:

```
gotify-server> unpacking sources
gotify-server> unpacking source archive /nix/store/mv491kvyrgscxz17xzn8d8vjk3qhmjbf-source
gotify-server> source root is source
gotify-server> patching sources
gotify-server> updateAutotoolsGnuConfigScriptsPhase
gotify-server> configuring
gotify-server> building
gotify-server> cp: cannot stat '/nix/store/q3snajjfb1snzp8zyjab746zk65nl58j-gotify-ui-2.2.4/libexec/gotify-ui/deps/gotify-ui/build': No such file or directory
gotify-server> /nix/store/7cni7ndy2pm18ysl5znq6znb30sxp156-stdenv-linux/setup: line 87: pop_var_context: head of shell_variables not a function context
gotify-server> /nix/store/7cni7ndy2pm18ysl5znq6znb30sxp156-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
```
