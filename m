From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc*: force building a cross compiler if host and target platform differ
Date: Mon, 17 May 2021 23:00:48 +0000
Message-ID: <123419.c842696267@nixpkgs.nixlore.dev>
In-Reply-To: <123419@nixpkgs.nixlore.dev>
References: <123419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123419#issuecomment-842696267
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice! I had to refresh myself as to why the other GCC prefix PR didn't do the trick, but it makes total sense now that I read both. Thanks!

Exactly, the other PR did fix `gccCrossStageStatic` which did not pass `--with-headers` in the first place, so the issue fixed here never occured.
