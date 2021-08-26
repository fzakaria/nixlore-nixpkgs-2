From: "stackshadow" <stackshadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-server: init code-server-module
Date: Thu, 26 Aug 2021 18:10:48 +0000
Message-ID: <135601.c906630826@nixpkgs.nixlore.dev>
In-Reply-To: <135601@nixpkgs.nixlore.dev>
References: <135601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135601#issuecomment-906630826
X-GitHub-Login: stackshadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > really hard to understand and maintain
> 
> The difference is, the [existing code-server package](https://github.com/NixOS/nixpkgs/blob/3047b87247f5266473493c7aaebd2e199a174814/pkgs/servers/code-server/default.nix) builds from source and the one in this PR apparently doesn't...
> Building from source is generally more flexible, allows patching, etc.

You're right :thinking: maybe i try to update the original code-server-package and transform this PR to an module-only PR.
I tested the module already against the pkgs.code-server and it works
