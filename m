From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.29.2 -> 0.30.0
Date: Tue, 19 Sep 2023 11:37:29 +0000
Message-ID: <256072.c1725332967@nixpkgs.nixlore.dev>
In-Reply-To: <256072@nixpkgs.nixlore.dev>
References: <256072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256072#issuecomment-1725332967
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering the diff on the test failure is `mtime` related, I suspect it's not the same as that powerpc64 issue. Likely it's a non-reproducible test that needs to be patched or disabled.
