From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lisp-modules-new: strip any unrelated defsystem from the .asd
Date: Thu, 20 Oct 2022 16:28:14 +0000
Message-ID: <196818.c1285840202@nixpkgs.nixlore.dev>
In-Reply-To: <196818@nixpkgs.nixlore.dev>
References: <196818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196818#issuecomment-1285840202
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


>In this PR I work around a problem this introduces, but before we merge it I'd say the real question is why do we do this?

1. Upstream Quicklisp system index does this.
2. Sometimes these additional systems are needed.
3. Sometimes they are actively not needed because they have too many extra deps, e.g. some tests.
3.1. Yes, there are some cyclical depednencies between ASD _files_ even though not between ASDF systems.
