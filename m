From: "tymscar" <tymscar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: fix remote dev server for IDEs
Date: Fri, 14 Jul 2023 20:27:37 +0000
Message-ID: <243533.c1636398397@nixpkgs.nixlore.dev>
In-Reply-To: <243533@nixpkgs.nixlore.dev>
References: <243533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243533#issuecomment-1636398397
X-GitHub-Login: tymscar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have tested and it works on:
- clion
- goland
- idea-ultimate
- phpstorm
- pycharm-professional
- ruby-mine
- webstorm

To run it after install you need to use the binary that comes with each ide, for example for webstorm its `webstorm-remote-dev-server run <path to project>`. Then it should appear on the client in the SSH tab inside of Gateway
