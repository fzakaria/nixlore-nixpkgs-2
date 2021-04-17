From: "layday" <layday@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VScodium 1.55.0 not working on darwin
Date: Sat, 17 Apr 2021 02:43:24 +0000
Message-ID: <119360.c821753663@nixpkgs.nixlore.dev>
In-Reply-To: <119360@nixpkgs.nixlore.dev>
References: <119360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119360#issuecomment-821753663
X-GitHub-Login: layday
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue here is that the bundled executable is no longer called "code" but "codium" and the generated symlink is broken.  The offending line is:

https://github.com/NixOS/nixpkgs/blob/e5cc06a1e806070693add4f231060a62b962fc44/pkgs/applications/editors/vscode/generic.nix#L78
