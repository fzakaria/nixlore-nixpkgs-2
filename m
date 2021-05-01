From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon-archive: init at 1.3.1
Date: Sat, 01 May 2021 10:18:14 +0000
Message-ID: <116181.c830606660@nixpkgs.nixlore.dev>
In-Reply-To: <116181@nixpkgs.nixlore.dev>
References: <116181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116181#issuecomment-830606660
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 So, I've been able to make `mastodonpy`'s tests work by adding some dependencies, including `pytest-cov` for code coverage, however I don't know if this makes sense to do code coverage in the `checkPhase`. Should I still remove `--cov=mastodon` in `setup.cfg`? In the case of `blurhash` there is no test, hence both unit testing and code coverage fail, so I've set `doCheck=false` and kept `pythonImportCheck = ["blurhash"]`.
