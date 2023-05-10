From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compilation of gfortran failed for riscv64
Date: Wed, 10 May 2023 03:36:17 +0000
Message-ID: <230626.c1541300672@nixpkgs.nixlore.dev>
In-Reply-To: <230626@nixpkgs.nixlore.dev>
References: <230626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230626#issuecomment-1541300672
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, it would be nice to have `/build/build/riscv64-unknown-linux-gnu/libgfortran/config.log`.

One of these days I am going to submit a PR that modifies `setup.sh` to cat `config.log` into the build stderr on failed builds...
