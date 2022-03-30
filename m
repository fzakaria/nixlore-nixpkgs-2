From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: don't hardcode ssh to reduce rebuild amounts of openssh
Date: Wed, 30 Mar 2022 19:27:50 +0000
Message-ID: <166334.r926621256@nixpkgs.nixlore.dev>
In-Reply-To: <166334@nixpkgs.nixlore.dev>
References: <166334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166334#pullrequestreview-926621256
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Not a permanent blocker / hard veto but instead of adding yet another Git package I'd rather think about not hard-coding the SSH binary by default:
- https://github.com/NixOS/nixpkgs/issues/160527#issuecomment-1045114855
- https://github.com/NixOS/nixpkgs/issues/1923#issuecomment-1045118292

A dedicated issue for discussing this would be nice.
