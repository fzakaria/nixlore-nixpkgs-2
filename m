From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos postgresql-backup: add `compression` option
Date: Wed, 04 Aug 2021 13:13:06 +0000
Message-ID: <132593.r722259912@nixpkgs.nixlore.dev>
In-Reply-To: <132593@nixpkgs.nixlore.dev>
References: <132593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132593#pullrequestreview-722259912
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could you extend the test to check the removal of the old backup when the compression format changes? That way you also test the correctness of the new options `"none"` and `"zstd"`.
