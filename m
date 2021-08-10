From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscx/ms-vsliveshare-vsliveshare: 1.0.4498 -> 1.0.4673
Date: Tue, 10 Aug 2021 13:12:21 +0000
Message-ID: <133346.c896016185@nixpkgs.nixlore.dev>
In-Reply-To: <133346@nixpkgs.nixlore.dev>
References: <133346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133346#issuecomment-896016185
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133346` at 51816dff run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- vscode-extensions.ms-vsliveshare.vsliveshare

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'xprop' doesn't match anything in file 'out/prod/extension-prod.js'
Near pkgs/misc/vscode-extensions/ms-vsliveshare-vsliveshare/default.nix:128:0:
```
    |
128 |     description = "Live Share lets you achieve greater confidence at speed by streamlining collaborative editing, debugging, and more in real-time during development";
    | ^
```
