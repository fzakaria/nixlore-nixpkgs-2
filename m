From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update unstable version naming conventions
Date: Mon, 19 Oct 2020 20:05:48 +0000
Message-ID: <100833.c712411822@nixpkgs.nixlore.dev>
In-Reply-To: <100833@nixpkgs.nixlore.dev>
References: <100833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100833#issuecomment-712411822
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we also mention that “If there are multiple version branches of a project installed, their `pname`s need to be distinct. For example `fooUnstable` should have `"foo-unstable"` as `pname` and `fooDev` should have `"foo-dev"` as `pname`. This can lead to having `-unstable` suffix both in `pname` and `version` but it should not matter.”
