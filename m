From: "nigelgbanks" <nigelgbanks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions.vadimcn.vscode-lldb fails to build
Date: Thu, 09 Jun 2022 15:28:41 +0000
Message-ID: <176697.c1151279537@nixpkgs.nixlore.dev>
In-Reply-To: <176697@nixpkgs.nixlore.dev>
References: <176697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176697#issuecomment-1151279537
X-GitHub-Login: nigelgbanks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be work on master:

 `nix build github:nixos/nixpkgs/master#vscode-extensions.vadimcn.vscode-lldb`
 
 @NickHu  you could override the package until unstable gets updated.
