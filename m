From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] concatTextFile: init
Date: Mon, 29 Nov 2021 16:31:16 +0000
Message-ID: <147690.r818035183@nixpkgs.nixlore.dev>
In-Reply-To: <147690@nixpkgs.nixlore.dev>
References: <147690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147690#pullrequestreview-818035183
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks alright, though an alternative route to fix the original problem would be to just do a `map (file: "${file}") cfg.hostFiles`, which explicitly copies the files into the store.

Concatenating files seems like it might be useful in other cases though, especially with shell scripts.
