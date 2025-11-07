From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proper module system documentation
Date: Fri, 07 Nov 2025 15:40:03 +0000
Message-ID: <196729.c3503259299@nixpkgs.nixlore.dev>
In-Reply-To: <196729@nixpkgs.nixlore.dev>
References: <196729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196729#issuecomment-3503259299
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discussed in module system maintainer meeting today:

Context:
- Started with review of https://github.com/NixOS/nixpkgs/pull/240531
  - [Review pad](https://pad.lassul.us/r0qxckmJSTOJZuEtSY4-4Q)
  - PR content is top-down and that makes it difficult to plan for if we don't know what the detailed docs will look like. (consequence of trying to give a high level account of what the module system is for the docs team 2 years ago)
  - Pivoted towards planning the overall structure for the module documentation. #240531 

Plan:
- Start documenting `lib.{types,modules,options}` using `nixdoc`
  - Reorganise into separate section from other sublibraries
  - Start with moving NixOS option type docs to `nixdoc`
    - Work on a separate branch until release branch-off
  - Then `lib.options` and `lib.modules`
- Come back to overview & concepts once we have the reference

Will update issue description with TODO list.
