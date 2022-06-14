From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Submodule refactor
Date: Tue, 14 Jun 2022 15:46:53 +0000
Message-ID: <177656.c1155382035@nixpkgs.nixlore.dev>
In-Reply-To: <177656@nixpkgs.nixlore.dev>
References: <177656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177656#issuecomment-1155382035
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Solves a bug with disappearing modules in repeated `moduleType/extendModules` use (hard to reproduce)
- Simplifies code
- Improves performance slightly
- Two authors converging towards the same solution
- Adds a test case
