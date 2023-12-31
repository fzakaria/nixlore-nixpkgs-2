From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sage cannot start Jupyter notebook
Date: Sun, 31 Dec 2023 12:52:21 +0000
Message-ID: <258458.c1872941588@nixpkgs.nixlore.dev>
In-Reply-To: <258458@nixpkgs.nixlore.dev>
References: <258458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258458#issuecomment-1872941588
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a consequence of the `notebook` upgrade in [690e58e](https://github.com/NixOS/nixpkgs/commit/690e58e11de69953a1e76d0b9cc5f8caee63badd)

Maybe a test can be added that fails when the notebook functionality gets broken. Ideally, this would help catch updates of dependencies that would break it again.
