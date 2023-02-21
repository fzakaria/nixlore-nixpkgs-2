From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.importCargoLock: add support for git dependencies that use workspace inheritance
Date: Tue, 21 Feb 2023 01:28:25 +0000
Message-ID: <217232.r1306496668@nixpkgs.nixlore.dev>
In-Reply-To: <217232@nixpkgs.nixlore.dev>
References: <217232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217232#pullrequestreview-1306496668
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Can't speak much about the changes to `matrix-conduit`, would appreciate a review from one of the maintainers.

The `importCargoLock` and `ruff` changes lgtm, would prefer if tests are done using `buildRustPackage` instead but this is up for discussion

Reviewed-by: figsoda <figsoda@users.noreply.github.com>
