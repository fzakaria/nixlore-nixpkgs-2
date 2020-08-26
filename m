From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/95] Fix cycle detected in Darwin->Linux cross GCC
Date: Wed, 26 Aug 2020 22:34:59 +0000
Message-ID: <96404.c681158396@nixpkgs.nixlore.dev>
In-Reply-To: <96404@nixpkgs.nixlore.dev>
References: <96404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96404#issuecomment-681158396
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like I said before, this probably won't affect "derivations" too much, but it could cause some awkwardness with `git bisect` creating "false positives" due to messed up git history. Also, it might cause a large amount of merge conflicts for people working on `staging-next`
