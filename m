From: "lelongg" <lelongg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustdesk: init at 1.1.8
Date: Tue, 08 Mar 2022 10:47:23 +0000
Message-ID: <160782.c1061644986@nixpkgs.nixlore.dev>
In-Reply-To: <160782@nixpkgs.nixlore.dev>
References: <160782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160782#issuecomment-1061644986
X-GitHub-Login: lelongg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @IvarWithoutBones `nixpkgs-review` should work now. Hopefully this also fixes @lelongg's build.

Tested again with `nix-shell --pure -p nixFlakes cacert --run 'NIXPKGS_ALLOW_UNFREE=1 nix run --impure github:NixOS/nixpkgs/1026afe#rustdesk'` and the error is still the same. It does not bother me since your flake works great for me but that's very intriguing considering nix reproducibility promises, but with "--impure" anything is possible...
