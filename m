From: "sagikazarmark" <sagikazarmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: golangci-lint does not build on darwin-x86_64 - undefined symbols
Date: Tue, 26 Apr 2022 09:38:20 +0000
Message-ID: <168984.c1109578141@nixpkgs.nixlore.dev>
In-Reply-To: <168984@nixpkgs.nixlore.dev>
References: <168984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168984#issuecomment-1109578141
X-GitHub-Login: sagikazarmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately golangci-lint breaks with Go 1.18 projects if it's built with 1.17 at the moment, so this only works if you run it in a 1.17 project.
