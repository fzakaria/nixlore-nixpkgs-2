From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: create symlinks for blas and lapack static archives
Date: Wed, 22 Dec 2021 10:40:17 +0000
Message-ID: <151049.c999471221@nixpkgs.nixlore.dev>
In-Reply-To: <151049@nixpkgs.nixlore.dev>
References: <151049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151049#issuecomment-999471221
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

.so symlinks are still recreated:

```
lukas@edwin ~/nixpkgs (master)> ls result/lib/
libblas.so  libblas.so.3  libcblas.so  libcblas.so.3  liblapacke.so  liblapacke.so.3  liblapack.so  liblapack.so.3  libopenblas.a  libopenblasp-r0.3.17.a
```
