From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hclfmt: fix build on darwin
Date: Mon, 25 Jul 2022 23:10:14 +0000
Message-ID: <182884.c1194750669@nixpkgs.nixlore.dev>
In-Reply-To: <182884@nixpkgs.nixlore.dev>
References: <182884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182884#issuecomment-1194750669
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so not sure if we should start doing that with this one.

Those were existing packages that we were trying to keep working, this is a new package.

Why not open a PR for the `x/sys` fix upstream and apply the patch here? Should only need something like this: https://github.com/wagoodman/dive/commit/fe9411c414418d839a8638bb9a12ccfc892b5845
