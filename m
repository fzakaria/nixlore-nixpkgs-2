From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.hashicorp.terraform: Init at 2.3.0
Date: Mon, 25 Jan 2021 12:06:47 +0000
Message-ID: <110505.c766771048@nixpkgs.nixlore.dev>
In-Reply-To: <110505@nixpkgs.nixlore.dev>
References: <110505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110505#issuecomment-766771048
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When users typically install the package to VSCode (without nix) it also doesn't install the language server, no?

Because if it should work on multiple linux versions you can't easily install it for the package manager. One way around this is to vendor it which has its own problems.

> While the plugin can optionally integrate with a system-level language server, I'm unsure why it would be required as a build dependency?

This is a common thing to do in nixpkgs so that we have everything for it to run and you do not need to install something in your user environment.
