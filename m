From: "scalavision" <scalavision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylance: init at 220.11.0
Date: Fri, 06 Nov 2020 16:28:42 +0000
Message-ID: <103025.c723172449@nixpkgs.nixlore.dev>
In-Reply-To: <103025@nixpkgs.nixlore.dev>
References: <103025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103025#issuecomment-723172449
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't find an easy way of testing this package, basically I added it to my global `configuration.nix` and built the system pointing vscode's nixpkgs to this branch. Basically using this hack:

* https://discourse.nixos.org/t/vscode-extensions-setup/1801/2

Running `vscode`, the plugin seems to be picked up and everything seems magically to work :-)
