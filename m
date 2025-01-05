From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Unconditionally warn about skipped native flags
Date: Sun, 05 Jan 2025 18:55:27 +0000
Message-ID: <203675.r2530948913@nixpkgs.nixlore.dev>
In-Reply-To: <203675@nixpkgs.nixlore.dev>
References: <203675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203675#pullrequestreview-2530948913
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think a hard failure on `NIX_ENFORCE_NO_NATIVE` might be a good idea, but this seems like a reasonable way to help gauge what the fallout of that might be.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
