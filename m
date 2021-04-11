From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] rustup: 1.22.1 -> 1.23.1
Date: Sun, 11 Apr 2021 17:37:27 +0000
Message-ID: <118897.c817343804@nixpkgs.nixlore.dev>
In-Reply-To: <118897@nixpkgs.nixlore.dev>
References: <118897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118897#issuecomment-817343804
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I did a bisect and it's https://github.com/rust-lang/rustup/commit/1b6ff176d54de66b9580393985658c6c416d7464 that introduces the issue. Which of course is still a big haystack.
