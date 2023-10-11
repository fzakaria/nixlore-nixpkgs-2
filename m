From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckdb: 0.9.0 -> 0.9.1
Date: Wed, 11 Oct 2023 16:10:59 +0000
Message-ID: <260423.c1758036422@nixpkgs.nixlore.dev>
In-Reply-To: <260423@nixpkgs.nixlore.dev>
References: <260423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260423#issuecomment-1758036422
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, same failures building that attribute locally in the branch for the 0.9.0 PR, so I guess the problem is sandboxing, and that the official aarch64-darwin builders don't have it enabled.
