From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.wandb: disable more tests
Date: Sun, 07 May 2023 03:02:05 +0000
Message-ID: <228803.c1537276304@nixpkgs.nixlore.dev>
In-Reply-To: <228803@nixpkgs.nixlore.dev>
References: <228803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228803#issuecomment-1537276304
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my `x86_64-linux` machine, `tests/pytest_tests/unit_tests/test_artifacts/test_storage.py` is not reproducible, sometimes passing and sometimes failing.
