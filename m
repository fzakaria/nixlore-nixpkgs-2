From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpc: work around clang limitations
Date: Fri, 06 Oct 2023 19:32:55 +0000
Message-ID: <253530.r1662680413@nixpkgs.nixlore.dev>
In-Reply-To: <253530@nixpkgs.nixlore.dev>
References: <253530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253530#pullrequestreview-1662680413
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Couldn't work out the proper override so I just merged in the LLVM bump. Reproduced both failure and success with that. So looks good to me.

I fixed a couple typos in the commit.

Reviewed-by: toonn <toonn@users.noreply.github.com>
