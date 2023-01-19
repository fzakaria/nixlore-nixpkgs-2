From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fluffychat: 1.2.0 -> 1.8.0
Date: Thu, 19 Jan 2023 10:29:41 +0000
Message-ID: <210287.c1396752719@nixpkgs.nixlore.dev>
In-Reply-To: <210287@nixpkgs.nixlore.dev>
References: <210287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210287#issuecomment-1396752719
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

flutter would do a checkout itself at build time, thus `.git` has to be preserved. We are currently using `make_deterministic_repo` to make the `.git` as reproducible as possible, but the attempt failed mysteriously.
