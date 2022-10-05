From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: remove dangling symlink
Date: Wed, 05 Oct 2022 23:54:57 +0000
Message-ID: <194664.r1132165248@nixpkgs.nixlore.dev>
In-Reply-To: <194664@nixpkgs.nixlore.dev>
References: <194664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194664#pullrequestreview-1132165248
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Test fails on aarch64-linux, but is already doing so on hydra.

diff LGTM and validated that there is in fact a dangling symlink currently, but not with this PR.

Reviewed-by: ajs124 <ajs124@users.noreply.github.com>
