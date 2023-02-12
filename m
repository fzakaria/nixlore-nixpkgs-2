From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitLab: support for private repositories
Date: Sun, 12 Feb 2023 23:05:59 +0000
Message-ID: <176950.c1427157686@nixpkgs.nixlore.dev>
In-Reply-To: <176950@nixpkgs.nixlore.dev>
References: <176950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176950#issuecomment-1427157686
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Rebased to `master`.
- Resolved a warning about deprecated `nodes.gitlab.config.services` -> `nodes.gitlab.services`.
- Backported the fix from 3cd1bd588842b11521ecc7950dad884137b6c97b regarding password complexity.
