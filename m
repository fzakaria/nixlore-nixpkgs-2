From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] dvc: 2.17.0 -> 2.43.1
Date: Mon, 06 Feb 2023 11:40:27 +0000
Message-ID: <213038.c1418946633@nixpkgs.nixlore.dev>
In-Reply-To: <213038@nixpkgs.nixlore.dev>
References: <213038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213038#issuecomment-1418946633
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao It looks like the PR that updated fsspec has been updated to remove that change, hence the failures. I'll either add a new PR to upgrade that module or see if we can relax the deps on this one.
