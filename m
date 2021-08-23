From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r-modules: fix R packages
Date: Mon, 23 Aug 2021 23:29:47 +0000
Message-ID: <128735.r736647020@nixpkgs.nixlore.dev>
In-Reply-To: <128735@nixpkgs.nixlore.dev>
References: <128735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128735#pullrequestreview-736647020
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think the approach in the PR you mentioned is also fine, but personally I'd rather wait until there are at least a few packages with the same requirements before introducing a more general solution. There is no special override category for `patchShebangs configure`, for example, and that certainly happens a whole lot more.

Therefore, I'm happy with the current changes once the `lwgeom` change is double-checked. Please post a comment when this PR is ready so we don't miss it :)

Reviewed-by: collares <collares@users.noreply.github.com>
