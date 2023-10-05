From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 2.11.1 -> 2.13.0
Date: Thu, 05 Oct 2023 20:19:27 +0000
Message-ID: <255998.c1749585985@nixpkgs.nixlore.dev>
In-Reply-To: <255998@nixpkgs.nixlore.dev>
References: <255998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255998#issuecomment-1749585985
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also interested in looking into 2.14.0, but for now the possible additional effort to adapt the already completed fixes seemed too unpredictable. Which is why I first tested some ideas on 2.13.0.

CUDA building was blocked by incompatible cuDNN and grpc versions. It should work now.

Some refactoring of the changes to `pkgs/top-level/python-packages.nix` might still be appropriate. Might be worth trying to fit all the dependency version interdependencies into a `rec` structure to make it more concise.
