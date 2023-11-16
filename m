From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xeus-cling: init at 0.15.3
Date: Thu, 16 Nov 2023 05:48:49 +0000
Message-ID: <244777.c1813827651@nixpkgs.nixlore.dev>
In-Reply-To: <244777@nixpkgs.nixlore.dev>
References: <244777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244777#issuecomment-1813827651
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review pr 244777

git worktree add /home/guangtao/.cache/nixpkgs-review/pr-244777-1/nixpkgs aba830385baac22d06a22085f5b5baeb88c8[15/19940]
Preparing worktree (detached HEAD aba830385baa)
Updating files: 100% (38022/38022), done.
HEAD is now at aba830385baa Merge pull request #267782 from kirillrdy/ruby_3_3
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home
/guangtao/.cache/nixpkgs-review/pr-244777-1/nixpkgs nixpkgs-overlays=/run/user/1000/tmplv9p4bk0 -qaP --xml --out-path --sh
ow-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff 86262c024073fba280bcb377edc47f6c4bdbb288
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home
/guangtao/.cache/nixpkgs-review/pr-244777-1/nixpkgs nixpkgs-overlays=/run/user/1000/tmplv9p4bk0 -qaP --xml --out-path --sh
ow-trace --no-allow-import-from-derivation --meta
1 package added:
xeus-cling (init at 0.15.3)

$ nix build --nix-path nixpkgs=/home/guangtao/.cache/nixpkgs-review/pr-244777-1/nixpkgs nixpkgs-overlays=/run/user/1000/tm
plv9p4bk0 --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivati
on --option build-use-sandbox relaxed -f /home/guangtao/.cache/nixpkgs-review/pr-244777-1/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/244777

1 package built:
xeus-cling

$ /nix/store/vxx4c6gc2zgfw870b40f06dmli6ljp34-nix-2.17.0/bin/nix-shell /home/guangtao/.cache/nixpkgs-review/pr-244777-1/sh
ell.nix --nix-path nixpkgs=/home/guangtao/.cache/nixpkgs-review/pr-244777-1/nixpkgs nixpkgs-overlays=/run/user/1000/tmplv9
p4bk0

@thomasjm, Could you reset your changes to one commit? thanks
