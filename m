From: "kolpav" <kolpav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.vite: init at 4.0.3
Date: Tue, 31 Jan 2023 20:25:02 +0000
Message-ID: <207708.c1411016981@nixpkgs.nixlore.dev>
In-Reply-To: <207708@nixpkgs.nixlore.dev>
References: <207708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207708#issuecomment-1411016981
X-GitHub-Login: kolpav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please can this get merged? I have tried it but I cannot tell if its working or not because the current nodejs-anything experience couldn't be worse I am currently going through

- npm/yarn/pnpm
- node2nix/yarn2nix/dream2nix/npmlock2nix/pnpm2nix
- nodejs-18/19
- flake/non-flake

You either get insanely long rebuilds, or `node-gyp` error or `sharp` error or vips something error or `vite` build dependency missing error you never know if you are getting closer to actual solution or further from it even if you build somehow passes.

Another funny error is something with `(^|.*\/)Generated\ Files($|\/.*)` invalid regex in `rules.nix` because previously mentioned libraries use `hercules-ci/gitignore.nix` which is inaccurate reimplementation of git's .gitignore logic.

(All of this unrelated to this PR I know)
