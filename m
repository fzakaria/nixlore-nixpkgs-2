From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: support cross-compilation
Date: Tue, 22 Jun 2021 17:43:58 +0000
Message-ID: <127722.c866196046@nixpkgs.nixlore.dev>
In-Reply-To: <127722@nixpkgs.nixlore.dev>
References: <127722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127722#issuecomment-866196046
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For this type of PRs fixing buildInputs vs nativeBuildInputs, you can set `strictDeps = true;` to prevent regressions.
