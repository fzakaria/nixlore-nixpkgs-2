From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss: fix build parallelism
Date: Mon, 13 Feb 2023 16:43:46 +0000
Message-ID: <216163.r1296041162@nixpkgs.nixlore.dev>
In-Reply-To: <216163@nixpkgs.nixlore.dev>
References: <216163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216163#pullrequestreview-1296041162
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The explicit buildPhase in general is not really nice like this, but let's leave that out of scope.

Especially the patching that doesn't belong there

Reviewed-by: Mindavi <Mindavi@users.noreply.github.com>
