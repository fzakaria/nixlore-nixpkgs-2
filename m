From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.18.5 -> 1.19.0
Date: Mon, 20 Mar 2023 14:14:15 +0000
Message-ID: <222193.r1348646730@nixpkgs.nixlore.dev>
In-Reply-To: <222193@nixpkgs.nixlore.dev>
References: <222193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222193#pullrequestreview-1348646730
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The patch and access token change obviously breaks `nixosTests.forgejo`, but I would argue that's perfectly fine, considering forgejo's v1.19.0-2 release is scheduled for tomorrow.

`pkgs.gitea{,data,tests}` build and run fine for me on x86_64-linux :+1:

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
