From: "chessai" <chessai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] puppeteer-cli: init
Date: Fri, 17 Jul 2020 17:49:42 +0000
Message-ID: <93321.c660252962@nixpkgs.nixlore.dev>
In-Reply-To: <93321@nixpkgs.nixlore.dev>
References: <93321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93321#issuecomment-660252962
X-GitHub-Login: chessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, mkYarnPackage uses IFD to turn package.json into yarn.nix

and i need to use yarn2nix (the binary) to generate a yarn.nix file and then set yarnNix = ./yarn.nix; to skip the IFD step
