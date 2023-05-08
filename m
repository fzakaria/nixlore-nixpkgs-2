From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.wandb: 0.15.0 -> 0.15.2
Date: Mon, 08 May 2023 07:08:04 +0000
Message-ID: <230619.c1537863139@nixpkgs.nixlore.dev>
In-Reply-To: <230619@nixpkgs.nixlore.dev>
References: <230619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230619#issuecomment-1537863139
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Essentially the same failures as 0.15.0, except that `tests/pytest_tests/unit_tests/test_artifacts/test_storage.py` passes twice on Hydra on `x86_64-linux`. I guess nothing has changed.
