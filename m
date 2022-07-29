From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kmymoney fails to build
Date: Fri, 29 Jul 2022 09:48:15 +0000
Message-ID: <182499.c1199084243@nixpkgs.nixlore.dev>
In-Reply-To: <182499@nixpkgs.nixlore.dev>
References: <182499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182499#issuecomment-1199084243
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://invent.kde.org/office/kmymoney/-/commit/265d4dc3d1dc8592ec1122aa04bfb7d431a43d5d (after resolving a trivial merge conflict) seems to fix this **if** one additionally changes `KMYMONEY_DEPRECATED` to `KMM_MYMONEY_DEPRECATED`.

(Before creating a PR, I'm going to try whether just changing `DEPRECATED` to `KMM_MYMONEY_DEPRECATED` also works or whether the changes to the imports are also needed.)
