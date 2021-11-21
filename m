From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lapack: include lapacke_utils.h in alternatives/lapack
Date: Sun, 21 Nov 2021 02:18:20 +0000
Message-ID: <146205.r811874022@nixpkgs.nixlore.dev>
In-Reply-To: <146205@nixpkgs.nixlore.dev>
References: <146205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146205#pullrequestreview-811874022
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

ofborg's darwin failures are due to needing 2d2d47227398480259d1d117c6bb974ce5a49f56. By cherry-picking that commit, lapack builds on x86_64-darwin and lapacke_utils is now included.

Reviewed-by: r-burns <r-burns@users.noreply.github.com>
