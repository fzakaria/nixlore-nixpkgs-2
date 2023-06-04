From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] public-inbox: 1.8.0 -> 1.9.0
Date: Sun, 04 Jun 2023 11:35:48 +0000
Message-ID: <207879.c1575532548@nixpkgs.nixlore.dev>
In-Reply-To: <207879@nixpkgs.nixlore.dev>
References: <207879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207879#issuecomment-1575532548
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and made the following changes:

- Fixed Inline::C by adding libxcrypt
- Dropped setting TMPDIR and XDG_RUNTIME_DIR since they seemed to be ignored
- Re-enabled tests fixed with git 2.39, since that's now in Nixpkgs

Sorry it took me so long to get round to this PR.
