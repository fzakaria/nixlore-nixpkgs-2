From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mix2nix: init at 0.1.2
Date: Tue, 04 May 2021 04:29:59 +0000
Message-ID: <121555.c831676039@nixpkgs.nixlore.dev>
In-Reply-To: <121555@nixpkgs.nixlore.dev>
References: <121555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121555#issuecomment-831676039
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more thing regarding the current state of things.
Recently I tried fetchMixDeps with a git dependency, it doesn't work when `useSandBox = true`.
So I don't think we lose anything by recommending mix2nix in the beam documentation.
Once this is merged I will have a go at the git dependencies (if somebody doesn't beat me to it).
