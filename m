From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-maat: init at 1.0.3
Date: Sat, 02 Sep 2023 14:31:09 +0000
Message-ID: <208350.c1703849125@nixpkgs.nixlore.dev>
In-Reply-To: <208350@nixpkgs.nixlore.dev>
References: <208350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208350#issuecomment-1703849125
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that there is no entry in `all-packages.nix`. I guess it's on purpose since the derivation is just a `.jar` which is meant to be included as a dependency in other derivation.
However, what's the point of wrapping it and create a `/bin/code-maat` then ?
