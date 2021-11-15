From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lscolors: 0.8.0 -> 0.8.1
Date: Mon, 15 Nov 2021 18:35:10 +0000
Message-ID: <145958.c969200978@nixpkgs.nixlore.dev>
In-Reply-To: <145958@nixpkgs.nixlore.dev>
References: <145958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145958#issuecomment-969200978
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Disables tests since they now attempt to create and set permissions on temporary files: https://github.com/sharkdp/lscolors/blob/c6e191b91f637058ba932a4f7b065f2e19d8a1ba/src/lib.rs#L577

Can't we `export TMPDIR=$(mktemp -d)` or something similar? Then the tests should have write-access inside, right?
