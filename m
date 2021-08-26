From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-server: init code-server-module
Date: Thu, 26 Aug 2021 15:55:14 +0000
Message-ID: <135601.c906535235@nixpkgs.nixlore.dev>
In-Reply-To: <135601@nixpkgs.nixlore.dev>
References: <135601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135601#issuecomment-906535235
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> really hard to understand and maintain 

The difference is, the [existing code-server package](https://github.com/NixOS/nixpkgs/blob/3047b87247f5266473493c7aaebd2e199a174814/pkgs/servers/code-server/default.nix) builds from source and the one in this PR apparently doesn't...
Building from source is generally more flexible, allows patching, etc. 

If there are issues updating code-server maybe the maintainers could help? i.e. create one of these issues tagging the maintainers https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+package+%28update%29%22

Having a module around code-server is a great idea but IMHO it should be done separately.
