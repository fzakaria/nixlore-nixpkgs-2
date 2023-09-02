From: "importantblimp" <importantblimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: pkgs.vscode-extensions.TheaFlowers.witch-hazel
Date: Sat, 02 Sep 2023 09:37:47 +0000
Message-ID: <172418.c1703779917@nixpkgs.nixlore.dev>
In-Reply-To: <172418@nixpkgs.nixlore.dev>
References: <172418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172418#issuecomment-1703779917
X-GitHub-Login: importantblimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@medecau I know it's not in nixpkgs, but [nix-community/nix-vscode-extensions](https://github.com/nix-community/nix-vscode-extensions) has many VS Code extensions including `witch-hazel`.
There are [reasons](https://discourse.nixos.org/t/vs-code-why-are-extensions-packaged-manually-and-not-automatically/20717) why VS Code extensions aren't typically included in nixpkgs. I don't know if that's official policy, but using `nix-community/nix-vscode-extensions` could get you started.

`extensions.[your system].vscode-marketplace.theaflowers.witch-hazel` is the attribute you're looking for in this case.
