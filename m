From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] proj: 8.2.1 -> 9.0.0
Date: Sat, 19 Mar 2022 19:13:31 +0000
Message-ID: <164879.c1073066380@nixpkgs.nixlore.dev>
In-Reply-To: <164879@nixpkgs.nixlore.dev>
References: <164879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164879#issuecomment-1073066380
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a good question.

1) ofborg  breaks during the tests on at least linux too, so this PR is not ready for merge. As they dropped autoconf the cmake configurations changed a little. May need a combination of some dylib fixes for darwin and some `$out` finagling overall -- still diagnosing.
2) Once I get point 1 resolved I'll see what `nixpkgs-review` yields. If stuff depending on this breaks I'll look into seeing what needs to be proj_8 and whether it's droppable.
