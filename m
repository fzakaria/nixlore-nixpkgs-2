From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitLab: support for private repositories
Date: Sat, 21 Oct 2023 13:30:57 +0000
Message-ID: <176950.c1773793211@nixpkgs.nixlore.dev>
In-Reply-To: <176950@nixpkgs.nixlore.dev>
References: <176950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176950#issuecomment-1773793211
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and added an `expires_at` attribute to the API calls creating new tokens (otherwise the call fails). I was unsuccessful using `nix-store --realise` as suggested by @roberth (see discussion above).

If you think it makes sense, I could split out the first 3 commits (to add `forceFetchGit` and `sparseCheckout` to `fetchFromGitLab`) into a separate PR, which is less complex and more generally useful than this one.
