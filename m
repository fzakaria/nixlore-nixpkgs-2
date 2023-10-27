From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quick-lint-js: support cross compiling
Date: Fri, 27 Oct 2023 03:08:04 +0000
Message-ID: <224306.c1782217244@nixpkgs.nixlore.dev>
In-Reply-To: <224306@nixpkgs.nixlore.dev>
References: <224306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224306#issuecomment-1782217244
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the patch again:
* Rebased onto master.
* Called preInstall/postInstall hooks per @Artturin recommendation.
* Patch an issue introduced in quick-lint-js 2.16.0 which broke cross-compilation.
* Re-ran testing.
