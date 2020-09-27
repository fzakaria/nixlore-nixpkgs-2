From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ponyc: update 0.38.1
Date: Sun, 27 Sep 2020 23:49:37 +0000
Message-ID: <98598.c699704999@nixpkgs.nixlore.dev>
In-Reply-To: <98598@nixpkgs.nixlore.dev>
References: <98598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98598#issuecomment-699704999
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl  - this commit should be interesting as I applied all your changes and re-pushed... but the build hash didn't change.

I am both surprised and impressed that s/clangStdenv/stdenv/ in the .nix file and adding stdenv = clangStdenv as an override in all-packages resulted in the same output!
