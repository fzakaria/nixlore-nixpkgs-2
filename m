From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aeson 1.5 tracking issue
Date: Fri, 08 Apr 2022 11:32:25 +0000
Message-ID: <167859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167859
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are still building some packages with `aeson` 1.5 which is a slight annoyance, so let's make a list and migrate them to 2.0 one by one!

Packages still using `aeson` 1.5:

* [x] `niv`
* [x] `nix-linter`
* [x] `vaultenv`
* [x] `stack`
* [x] `descriptive`
* [x] `mattermost-api`, `matterhorn`
* [x] `elmPackages`
* [x] `spago`, `bower-json`
* [x] `ghcjs`

Packages that are failing because they don't support `aeson` 2.0 (but also haven't been overridden to use 1.5):

* [x] `ghcjs` #166553
* [x] `jl`
* [x] `hasura-graphql-engine` (because of `haskellPackages.graphql-parser`)

cc @NixOS/haskell

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167859
