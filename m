From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix search does not show Node packages
Date: Wed, 02 Feb 2022 14:58:02 +0000
Message-ID: <157851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157851
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Description**

Running `nix search nixpkgs QUERY` does not show Node packages. However, they show up on the [package search web tool](https://search.nixos.org/packages).

**Steps To Reproduce**

1. Go to [package search web tool](https://search.nixos.org/packages).
2. Search for `vue-language-server`. (Any Node package will do the job, but let's use this as an example)
3. You will find the packages `nodePackages.vue-language-server` and `nodePackages_latest.vue-language-server`.
4. Run `nix search nixpkgs vue-language-server` in your terminal.
5. You will **NOT** find the packages `nodePackages.vue-language-server` and `nodePackages_latest.vue-language-server`.

**Expected behavior**

When running `nix search nixpkgs vue-language-server`, I should find `nodePackages.vue-language-server` and `nodePackages_latest.vue-language-server`. This would change for different queries, but the idea is that I should see the Node packages in my search results in the command line.

**`nix-env --version` output**

`nix-env (Nix) 2.7.0pre20220124_0a70b37`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157851
