From: "dainslef" <dainslef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.66.2 -> 1.67.0
Date: Wed, 11 May 2022 11:13:48 +0000
Message-ID: <171748.c1123590832@nixpkgs.nixlore.dev>
In-Reply-To: <171748@nixpkgs.nixlore.dev>
References: <171748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171748#issuecomment-1123590832
X-GitHub-Login: dainslef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After vscode upgrade to 1.67, it seems can't work. I run `code` command in terminal, get warning message:
> 
> ```
> Warning: 'ozone-platform' is not in the list of known options, but still passed to Electron/Chromium.
> ```
> 
> And no vscode window is opened.

I find a temporary solution, use `/nix/store/zzsf75s9ipidqbnj8ypyknvkmdb77pws-vscode-1.67.0/lib/vscode/bin/code ` directly can open a vscode window.
