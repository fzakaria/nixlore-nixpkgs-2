From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use different versions of nixpkgs for the nodes than the one used for the nixos test
Date: Wed, 12 Oct 2022 07:07:22 +0000
Message-ID: <195600.c1275691200@nixpkgs.nixlore.dev>
In-Reply-To: <195600@nixpkgs.nixlore.dev>
References: <195600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195600#issuecomment-1275691200
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that it could be nice if the functions also accepts the `nixosConfiguration` of a flake file. This way we can easily write tests for an arbitrary flake configuration, and even make node with different nixpkgs versions interact. I'm not the first one with this request https://discourse.nixos.org/t/nixostest-with-flake-configurations/11542
