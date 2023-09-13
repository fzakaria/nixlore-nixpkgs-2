From: "jaudiger" <jaudiger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to build Rust programs on darwin
Date: Wed, 13 Sep 2023 19:10:44 +0000
Message-ID: <254104.c1718173892@nixpkgs.nixlore.dev>
In-Reply-To: <254104@nixpkgs.nixlore.dev>
References: <254104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254104#issuecomment-1718173892
X-GitHub-Login: jaudiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I resolved the aforementioned issue by using the `mktemp` package from Nix. It seems there is a compatibility issue with the `mktemp` package from MacOS. An option seems to be use by a tool, and this option does not exist in the version of the package exposed by MacOS. If I'm using the one from Nix, I'm now able to build Rust programs.
