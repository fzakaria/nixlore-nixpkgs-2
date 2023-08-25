From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gickup: init at 0.10.18
Date: Fri, 25 Aug 2023 20:52:11 +0000
Message-ID: <249406.r1596497284@nixpkgs.nixlore.dev>
In-Reply-To: <249406@nixpkgs.nixlore.dev>
References: <249406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249406#pullrequestreview-1596497284
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

output binary has no version, please add `ldflags = ["-X main.version=${version}"];`

https://nixos.org/manual/nixpkgs/stable/#ssec-go-common-attributes
