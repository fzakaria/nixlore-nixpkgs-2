From: "aarmn" <aarmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slidev: Presentation Slides for Developers
Date: Mon, 28 Nov 2022 01:52:53 +0000
Message-ID: <198297.c1328424460@nixpkgs.nixlore.dev>
In-Reply-To: <198297@nixpkgs.nixlore.dev>
References: <198297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198297#issuecomment-1328424460
X-GitHub-Login: aarmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Although @aarmn I think it should be under nodePackages, because there are already plenty of tools in there, like `tailwindcss` and a lot of the JS-based LSP servers

Yup, but it's a non-dev, non-lib utility, so the case is similar to poetry pkg for python (I think it makes more sense to pkg this without namespace, maybe even more than poetry), It's end-user enough to doesn't matter its node and make sense not to be there, but I let the final decision be taken by the people who take the task and do it.
