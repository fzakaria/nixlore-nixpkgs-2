From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/security/wrappers: simplifications and a fix for #98863
Date: Mon, 14 Nov 2022 14:23:47 +0000
Message-ID: <199599.c1313803494@nixpkgs.nixlore.dev>
In-Reply-To: <199599@nixpkgs.nixlore.dev>
References: <199599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199599#issuecomment-1313803494
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great. In this case I've made all the subsequent changes necessary to fix #98863 for S[UG]ID binaries and added them to this PR (together with a regression test). Please take a look at commit descriptions to see motivations for the individual changes and arguments for their safety. I will try to fix things for binaries with file capabilities in a later PR, once I understand what invariants we'd want to preserve (e.g. what should happen if we can only assert some, but not all, relevant capabilities).
