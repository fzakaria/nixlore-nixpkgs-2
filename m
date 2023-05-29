From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ms liveshare macOS
Date: Mon, 29 May 2023 13:33:48 +0000
Message-ID: <163202.c1567146974@nixpkgs.nixlore.dev>
In-Reply-To: <163202@nixpkgs.nixlore.dev>
References: <163202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163202#issuecomment-1567146974
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The extension is defined here: https://github.com/NixOS/nixpkgs/blob/8b8a64d737ebd31924b4e86f3c46afccff7141b3/pkgs/applications/editors/vscode/extensions/ms-vsliveshare.vsliveshare/default.nix#L2

You can start with trying to remove the `platforms` attribute (see https://github.com/NixOS/nixpkgs/blob/8b8a64d737ebd31924b4e86f3c46afccff7141b3/pkgs/applications/editors/vscode/extensions/ms-vsliveshare.vsliveshare/default.nix#L52), and testing if it works. Since the newer extension versions are pure js, it should work without futher changes.
