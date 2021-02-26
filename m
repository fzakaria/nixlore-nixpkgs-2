From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] misc/vscode-extensions: improve scripts for updating VSC extensions
Date: Fri, 26 Feb 2021 22:21:54 +0000
Message-ID: <113280.c786924736@nixpkgs.nixlore.dev>
In-Reply-To: <113280@nixpkgs.nixlore.dev>
References: <113280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113280#issuecomment-786924736
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a change of heart and decided to remove the existing script which lists installed extensions. After extracting the other bit it became apparent that listing extensions is a bit of bash when the user can just call `code --list-extensions`. I don't think abstracting that away helps.

I also added documentation, as was asked. I took some cues from the existing info in the Wiki:

- https://nixos.wiki/wiki/Vscode
- https://nixos.wiki/wiki/VSCodium

Please let me know if that's in the right direction 🙏
