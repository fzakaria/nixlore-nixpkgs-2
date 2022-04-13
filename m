From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-fhs and vscodium-fhs crash on execution for non-NixOS
Date: Wed, 13 Apr 2022 18:33:23 +0000
Message-ID: <168431.c1098361012@nixpkgs.nixlore.dev>
In-Reply-To: <168431@nixpkgs.nixlore.dev>
References: <168431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168431#issuecomment-1098361012
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> glXQueryExtensionsString returned NULL

This is most likely related to the opengl driver problem Nix packages have when running on non-NixOS systems.

See #9415.

@ramesh45345 can you try running codium with the flag `--disable-gpu`?
