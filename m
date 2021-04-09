From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoxide: 0.5.0 -> 0.6.0; fix darwin build
Date: Fri, 09 Apr 2021 06:41:25 +0000
Message-ID: <118875.r632087769@nixpkgs.nixlore.dev>
In-Reply-To: <118875@nixpkgs.nixlore.dev>
References: <118875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118875#pullrequestreview-632087769
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The `sha256-` works just fine in the hash, but its a bit redundant when you're specifying `sha256 = "sha256-`. That's the only reason I made that comment, and it truly was a nit.

If you wouldn't mind squashing these two commits together, I'll gladly merge (after borg finishes its checks again).

Reviewed-by: cole-h <cole-h@users.noreply.github.com>
