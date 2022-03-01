From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: add mips64el to list of bootstrap tarballs
Date: Tue, 01 Mar 2022 05:09:59 +0000
Message-ID: <162070.c1055026422@nixpkgs.nixlore.dev>
In-Reply-To: <162070@nixpkgs.nixlore.dev>
References: <162070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162070#issuecomment-1055026422
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also if this is merged when we have a newer version of rust in staging/staging-next (as we do currently, 1.59) we'll end up with a hash mismatch for the `mips64el-unknown-linux-gnuabi64` bootstrap when the newer version is merged to master.

I would think that constitutes an argument for merging the one-line change to `print-hashes.sh` sooner rather than later.

I have updated this PR to change only `print-hashes.sh`.  That way it won't conflict with any version upgrades, and the mips64el hash will get added automatically the next time somebody runs the `print-hashes.sh` script.
