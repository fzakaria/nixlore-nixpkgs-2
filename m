From: "therishidesai" <therishidesai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcap-cli: init at v0.0.31
Date: Mon, 14 Aug 2023 23:00:16 +0000
Message-ID: <220057.c1678197174@nixpkgs.nixlore.dev>
In-Reply-To: <220057@nixpkgs.nixlore.dev>
References: <220057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220057#issuecomment-1678197174
X-GitHub-Login: therishidesai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there any updates on this PR? MCAP is a really powerful tool for robotics that I would love to see get merged

Haven’t worked on this a while, but I couldn’t get the go tests to pass for mcap to pass in nix since they require GOWORK. I could set `doCheck = false` and skip the tests for the package
