From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] igraph: 0.7.1 -> 0.8.2
Date: Thu, 25 Jun 2020 16:19:29 +0000
Message-ID: <91473.c649670291@nixpkgs.nixlore.dev>
In-Reply-To: <91473@nixpkgs.nixlore.dev>
References: <91473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91473#issuecomment-649670291
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like tests also fail on aarch64. If that's a blocker, then we can disable tests, and in that case, we ought to use nixpkgs instead of vendored libraries. All of that is possible; LMK.
