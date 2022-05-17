From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Hydra updates 2
Date: Tue, 17 May 2022 05:56:50 +0000
Message-ID: <172242.c1128443424@nixpkgs.nixlore.dev>
In-Reply-To: <172242@nixpkgs.nixlore.dev>
References: <172242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172242#issuecomment-1128443424
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What if you pre-canonicalize the path before passing it in?

```
hydra-eval-jobs -I $(realpath .) $(realpath pkgs/top-level/release-haskell.nix) >/dev/null
warning: `--gc-roots-dir' not specified
error: access to canonical path '/nix/store/7c31varbjxw5by94yxhdcpqbmxqdlvd2-user-environment' is forbidden in restricted mode
error: access to canonical path '/nix/store/7c31varbjxw5by94yxhdcpqbmxqdlvd2-user-environment' is forbidden in restricted mode
error: access to canonical path '/nix/store/7c31varbjxw5by94yxhdcpqbmxqdlvd2-user-environment' is forbidden in restricted mode
error: access to canonical path '/nix/store/7c31varbjxw5by94yxhdcpqbmxqdlvd2-user-environment' is forbidden in restricted mode
error: access to canonical path '/nix/store/7c31varbjxw5by94yxhdcpqbmxqdlvd2-user-environment' is forbidden in restricted mode
…
```
