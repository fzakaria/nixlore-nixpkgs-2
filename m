From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cc-wrapper: deunify clang/gcc treatment of -isystem
Date: Sat, 08 Apr 2023 08:27:23 +0000
Message-ID: <225220.c1500824949@nixpkgs.nixlore.dev>
In-Reply-To: <225220@nixpkgs.nixlore.dev>
References: <225220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225220#issuecomment-1500824949
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My first draft of this PR included 4bdc817f052c1140897f20736735f183622d1563 which causes `scipy` (which is a prerequisite of `scikit-learn`) to fail for the same reason that `scikit-learn` fails.  So I wrote a fix for the failure under those circumstances.

I'm currently verifying that the fix in this PR also fixes `scikit-learn`.  ~~I'm pretty sure it does.~~ Edit: it does not.
