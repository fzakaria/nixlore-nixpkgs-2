From: "thanegill" <thanegill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.attrsets.mergeAttrsList`: init
Date: Fri, 23 Feb 2024 20:38:54 +0000
Message-ID: <244187.c1961960073@nixpkgs.nixlore.dev>
In-Reply-To: <244187@nixpkgs.nixlore.dev>
References: <244187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244187#issuecomment-1961960073
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there is a reason this function is not also set top-level under `lib`? Most (all?) lib functions seem to be defined under a section, such as this one under `lib.attrsets`, but also inherited to be a top-level lib function in `/lib/default.nix`.
