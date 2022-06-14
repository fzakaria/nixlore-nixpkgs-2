From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: use patched git version from gitaly
Date: Tue, 14 Jun 2022 13:41:33 +0000
Message-ID: <174393.c1155203609@nixpkgs.nixlore.dev>
In-Reply-To: <174393@nixpkgs.nixlore.dev>
References: <174393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174393#issuecomment-1155203609
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'm seeing this issue as well. I think this approach seems good enough for now. If it diverges too much in the future, we'll have to create a separate git package for gitaly. Maybe you could update it to git 2.36.0, though? The patches are in the sources of our currently packaged version of gitaly.
