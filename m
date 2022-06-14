From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: use patched git version from gitaly
Date: Tue, 14 Jun 2022 17:42:47 +0000
Message-ID: <174393.c1155505968@nixpkgs.nixlore.dev>
In-Reply-To: <174393@nixpkgs.nixlore.dev>
References: <174393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174393#issuecomment-1155505968
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I tried cherry-picking this to stable, which solved the issue for me. Then I tried switching to 2.36.0, but saw the issue reappear. Lastly, I tried downgrading to 2.35.1 again, but without the patches, which again solved the issue, so it seems the issue was simply caused by the upgrade of git.
