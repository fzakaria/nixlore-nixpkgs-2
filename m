From: "StarLederer" <StarLederer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VSCode is missing code-tunnel binary
Date: Sun, 10 Sep 2023 05:38:56 +0000
Message-ID: <250794.c1712720924@nixpkgs.nixlore.dev>
In-Reply-To: <250794@nixpkgs.nixlore.dev>
References: <250794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250794#issuecomment-1712720924
X-GitHub-Login: StarLederer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The binary is now present but unfortunately it is only able to fully work in vscode-fhs.

The binary itself works correctly but part of its behavior is to download and run vscode-server binaries from Microsoft (depending on which version of VS Code client it trying to connect) and those binaries are not patched. I'm not an expert at nix but as far as I remember there were tools that can wrap most binaries and make them work... nix-ld maybe? Would it be possible to apply a source patch to vscode to make it run server binaries inside that?

> Note: I originally posted this comment to your PR by accident
