From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Tue, 07 Jul 2026 20:56:53 +0000
Message-ID: <205690.c4908758899@nixpkgs.nixlore.dev>
In-Reply-To: <205690@nixpkgs.nixlore.dev>
References: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-4908758899
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that worked. Eval was surprisingly quick actually.
 
Looks like we're almost done with the env variables. Remaining instances:
* `tree-sitter-grammars` - fixed on staging
* Bootstrap packages
* https://github.com/NixOS/nixpkgs/pull/538993
* `R` in Apache Spark - indeed looks like a false positive
* `structuredAttrsByDefault.test-golden-example-structuredAttrs` - I assume this is on purpose?
