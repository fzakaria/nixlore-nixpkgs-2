From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add `github-pages` gem.
Date: Mon, 09 Aug 2021 09:20:44 +0000
Message-ID: <133244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133244
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
To be able to preview my GitHub Pages site, I need the `github-pages` gem. Since I'm not a Ruby user, it would feel simpler to me if I was able to just run `nix-shell -p "ruby.withPackages (ps: with ps; [ github-pages ])"` instead of following the `bundle lock; bundix` process myself for my GitHub Pages repo.

I have tried to add the gem myself (add it to `pkgs/development/ruby-modules/with-packages/Gemfile` then run `./maintainers/scripts/update-ruby-packages`) but it runs the "Resolving dependencies" step (during the call to `bundle lock`) forever. I'm not knowledgeable enough to know how to debug this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133244
