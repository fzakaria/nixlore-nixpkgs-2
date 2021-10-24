From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: Fix thread cleanup and execute
Date: Sun, 24 Oct 2021 13:50:38 +0000
Message-ID: <142560.c950328913@nixpkgs.nixlore.dev>
In-Reply-To: <142560@nixpkgs.nixlore.dev>
References: <142560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142560#issuecomment-950328913
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this since I reimplemented `execute()` refactor in #142747 now. This time there should not be quadratic complexity because we use a shifting window.
