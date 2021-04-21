From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnn: don't make supported tools a requirement
Date: Wed, 21 Apr 2021 14:55:42 +0000
Message-ID: <119816.c824127679@nixpkgs.nixlore.dev>
In-Reply-To: <119816@nixpkgs.nixlore.dev>
References: <119816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119816#issuecomment-824127679
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@midchildan Nix doesn't support "optional" dependencies, so in nixpkgs we usually provide packages as complete as possible. Policy discussion aside, this PR assumes that the end users will bother to learn to override `nnn` with this new `withExtraTools` option instead of just adding those packages on per-needed basis. I don't believe this will actually happen in practice. We might as well just drop support for building `withExtraTools = true` altogether.
