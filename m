From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] semiphemeral: init at 0.6
Date: Sun, 25 Apr 2021 19:29:44 +0000
Message-ID: <120619.r644173355@nixpkgs.nixlore.dev>
In-Reply-To: <120619@nixpkgs.nixlore.dev>
References: <120619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120619#pullrequestreview-644173355
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This isn't a Python module (no `import semiphemeral`), so put it in `pkgs/tools/...`.

Also, you need exactly two commits:
* `maintainers: add amanjeev` and
* `semiphemeral: init at 0.6`
