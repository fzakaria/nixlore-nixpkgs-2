From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] node-packages: updates, including node2nix 1.9.0
Date: Mon, 25 Jan 2021 08:30:30 +0000
Message-ID: <110394.c766644473@nixpkgs.nixlore.dev>
In-Reply-To: <110394@nixpkgs.nixlore.dev>
References: <110394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110394#issuecomment-766644473
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just noticed you targeted staging which is not needed with only a few hundred rebuilds.

Ok!

> If you change the base branch to master we should be good to go.

I fixed `spacegun`, but there are still a couple of build failures reported by nixpkgs-review (lumo, matrix-appservice-slack, sage (sagemath), sageWithDoc, vscode-extensions.vadimcn.vscode-lldb). Should we look into those before merging? lumo seems like something we'd perhaps not want to break, not familiar with the others.
