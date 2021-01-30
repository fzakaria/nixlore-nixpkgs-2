From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcrypt_1_5: mark as insecure
Date: Sat, 30 Jan 2021 00:37:54 +0000
Message-ID: <111215.r579703230@nixpkgs.nixlore.dev>
In-Reply-To: <111215@nixpkgs.nixlore.dev>
References: <111215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111215#pullrequestreview-579703230
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

On 20.09 `bracket` also uses `libgcrypt_1_5`, as 89cb93aefed79d51ed05d42a2caaadf2a18148e3 wasn't backported.

As I currently don't see an effort to upgrade staruml and I'm not very motivated to do it myself I think we should just merge (and backport) this.

Reviewed-by: erictapen <erictapen@users.noreply.github.com>
