From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord requires upgrade to 0.0.12
Date: Thu, 25 Mar 2021 00:44:50 +0000
Message-ID: <97828.c806276137@nixpkgs.nixlore.dev>
In-Reply-To: <97828@nixpkgs.nixlore.dev>
References: <97828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97828#issuecomment-806276137
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is discord is pinned to a specific version in nix, and version needs to be manually bumped by humans, and so it will forever be an issue until there's someway to "unpin" a package from a hash value, and let upstream control version releases.

Maybe a discussion should be opened around adding mechanisms for this.
