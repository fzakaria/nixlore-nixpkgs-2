From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix string context lost in `linkFarm`
Date: Sun, 15 May 2022 17:19:41 +0000
Message-ID: <173059.c1126981938@nixpkgs.nixlore.dev>
In-Reply-To: <173059@nixpkgs.nixlore.dev>
References: <173059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173059#issuecomment-1126981938
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You change does not reject absolute paths passed as strings, and breaks their escaping that worked before

You are right, sorry.

> maybe we misunderstood, but isn't it legal to set eg path = "${somePkg}/lib/path with spaces"?

You are right, this patch breaks that. https://github.com/NixOS/nixpkgs/pull/172569 was correct in this case.
