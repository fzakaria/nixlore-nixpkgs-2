From: "MichaelPachec0" <MichaelPachec0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions.vadimcn.vscode-lldb: python interpreter fails with invalid pathname on module load
Date: Wed, 28 Jun 2023 23:15:18 +0000
Message-ID: <239403.c1612228094@nixpkgs.nixlore.dev>
In-Reply-To: <239403@nixpkgs.nixlore.dev>
References: <239403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239403#issuecomment-1612228094
X-GitHub-Login: MichaelPachec0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have looked at the package and have fixed it locally (tested on nixos + neovim + dap, &str's are now deref'ed and show the underlying u8 slice), will see about sending in a pr ~~tomorrow~~ soon.
