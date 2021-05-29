From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Sat, 29 May 2021 00:18:35 +0000
Message-ID: <121583.c850733551@nixpkgs.nixlore.dev>
In-Reply-To: <121583@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#issuecomment-850733551
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. 1.2) Can [VSCode package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/vscode.nix?rgh-link-date=2021-05-27T17%3A21%3A54Z) still legally use Microsoft Marketplace?

We are just continue to use it because otherwise the vscode in NixOS is unusable when also managing extensions with nix.

Technically only the distributed version of VSCode from Microsoft is allowed to use it according to their Policy but there exist no technical measures that enforce that. If you are locally changing when base URLs from vsix to the Microsoft store everything will continue to work.
