From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] searx: 0.18.0 -> 1.0.0
Date: Sun, 18 Apr 2021 13:12:22 +0000
Message-ID: <119529.r638329487@nixpkgs.nixlore.dev>
In-Reply-To: <119529@nixpkgs.nixlore.dev>
References: <119529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119529#pullrequestreview-638329487
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds, macos 10.14 & nixos tests pass, x86_64.

If you really wanted to get _some_ assurance back without the `checkPhase` you could add a `pythonImportsCheck`. I realize this is more an application than a module, but the `toPythonModule` implies that it is used as a module in at least some capacity.

Reviewed-by: risicle <risicle@users.noreply.github.com>
