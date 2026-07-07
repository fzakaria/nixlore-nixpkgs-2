From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Tue, 07 Jul 2026 12:48:43 +0000
Message-ID: <205690.c4903959807@nixpkgs.nixlore.dev>
In-Reply-To: <205690@nixpkgs.nixlore.dev>
References: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-4903959807
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Made a script to gather all uppercase variables (potential env vars). It use a hack to retrieve the verbatim args but it works :D
> 
> https://gist.github.com/Sigmanificient/8b8858dc06a7a2efa6876a0d5cb127e8

@Sigmanificient How do I eval this expression to get your output? If I try to import it in the repl and try to print it I get the trace spam, but it prints an empty list as the final result.

I think we're very close to finishing this bit (coq/rocq has been sorted, tree-sitter-grammars is sorted on staging, your recent PRs are merged), so this would be a good time to catch and fix the stragglers.
