From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] make-derivation.nix: warn that meta.available is deprecated
Date: Tue, 25 Apr 2023 13:22:52 +0000
Message-ID: <227342.c1521783785@nixpkgs.nixlore.dev>
In-Reply-To: <227342@nixpkgs.nixlore.dev>
References: <227342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227342#issuecomment-1521783785
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, `hydra-eval-jobs` never looks at `meta.available`, so it should be possible to `builtins.removeAttrs meta [ "available" ]` in `hydraJob` to circumvent this problem.
