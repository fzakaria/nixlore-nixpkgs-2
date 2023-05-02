From: "shlok" <shlok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.streamly-archive: unbreak
Date: Tue, 02 May 2023 09:37:54 +0000
Message-ID: <229443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229443
X-GitHub-Login: shlok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done

- [x] Tested compilation of all pkgs that depend on this change using `nix-build --no-out-link -A haskellPackages.streamly-archive --arg config '{ allowBroken = true; }'`
- [x] Ran `maintainers/scripts/haskell/regenerate-hackage-packages.sh --fast` and included the result in the PR. (Running this without `--fast` yielded a `rm: cannot remove 'transitive-broken.ZwXjyKT': No such file or directory` error, and resulted in a few changes to `transitive-broken.yaml` that had nothing to do with `streamly-archive`.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/229443
base-commit: 2a950c290ccc463abe5d43b796b68cd7a2a556a0
