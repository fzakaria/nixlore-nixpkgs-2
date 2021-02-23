From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tpm2-pytss: init at 0.2.4
Date: Tue, 23 Feb 2021 05:39:42 +0000
Message-ID: <114071.c783923541@nixpkgs.nixlore.dev>
In-Reply-To: <114071@nixpkgs.nixlore.dev>
References: <114071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114071#issuecomment-783923541
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

something is not right with this closure. It does not work in a nix-shell --pure, I suspect my environment was leaking when I was testing it.

I can't get the python to dynamically load the tcti libraries.
