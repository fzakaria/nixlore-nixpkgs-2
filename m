From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanjuuni: init at 0.2
Date: Sat, 31 Dec 2022 14:11:54 +0000
Message-ID: <208462.r1233357121@nixpkgs.nixlore.dev>
In-Reply-To: <208462@nixpkgs.nixlore.dev>
References: <208462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208462#pullrequestreview-1233357121
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Unfortunately the crappy interface of Github does not allow edit/comment  the commit messages. 

1. commit titles have only lowercase letters. There is no need to write `maintainers: Add My Self` when you can add `maintainers: add myself`
2. prefix version with `v`, `version`, `release`, `rel.`, `bumpy` or other strings in the commit title is not allowed even when the upstream project does it (and this is not even the case here).
3. you do not need to document each change and fixup like `fix sha256`, `fi typo` . Just rebase/squash them as if you made no error.
4. read the [Nipkgs manual](https://nixos.org/manual/nixpkgs/stable/#chap-submitting-changes)
