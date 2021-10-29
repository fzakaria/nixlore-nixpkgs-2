From: "hypevhs" <hypevhs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fhs-userenv-bubblewrap: add ca-certificates to fhs
Date: Fri, 29 Oct 2021 17:32:48 +0000
Message-ID: <143198.c954920143@nixpkgs.nixlore.dev>
In-Reply-To: <143198@nixpkgs.nixlore.dev>
References: <143198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143198#issuecomment-954920143
X-GitHub-Login: hypevhs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review successfully builds 65/66 packages. That's everything except for `timedoctor` due to one dependency's build failure that already exists in master. I've verified the symlinks are broken in master and fixed in this PR by running `steam-run ls ...`.
