From: "qjoly" <qjoly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aiac: init at 2.2.0
Date: Thu, 20 Apr 2023 09:40:44 +0000
Message-ID: <227228.c1516028536@nixpkgs.nixlore.dev>
In-Reply-To: <227228@nixpkgs.nixlore.dev>
References: <227228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227228#issuecomment-1516028536
X-GitHub-Login: qjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of nixpkgs-review
```
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f /home/kiko/.cache/nixpkgs-review/pr-227228/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta

1 package added:
aiac (init at 2.2.0)

$ nix build --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/kiko/.cache/nixpkgs-review/pr-227228/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/227228

1 package built:
aiac
```
