From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitea: 1.19.4 -> 1.20.0
Date: Sat, 22 Jul 2023 13:57:13 +0000
Message-ID: <243883.c1646589753@nixpkgs.nixlore.dev>
In-Reply-To: <243883@nixpkgs.nixlore.dev>
References: <243883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243883#issuecomment-1646589753
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Type = "notify"` from b61919e5e0b4a6ad12eededfee4af703a9182c4e puts Forgejo in a crash loop (every ~90 seconds), as Forgejo isn't at v1.20 yet (scheduled for July 24).

And I would have preferred that `packages.CHUNKED_UPLOAD_PATH` to be a `mkDefault` instead.
