From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.flask_migrate: 2.6.0 -> 2.7.0
Date: Wed, 24 Feb 2021 23:24:26 +0000
Message-ID: <114294.c785460354@nixpkgs.nixlore.dev>
In-Reply-To: <114294@nixpkgs.nixlore.dev>
References: <114294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114294#issuecomment-785460354
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114294` at 0e6735fc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built:

- python37Packages.flask_migrate <https://gist.github.com/8ffcd516d6002841c05fd82e60f899b4>
- python37Packages.ihatemoney <https://gist.github.com/1f213a5fcddbde5d878540e0d6471f0d>
- python37Packages.privacyidea <https://gist.github.com/44b2f7083d51f3ec59e7b2f3350b140a>
- python38Packages.flask_migrate <https://gist.github.com/0ea02d3a2bf683d36093f9b2b1b88ca5>
- python38Packages.ihatemoney <https://gist.github.com/29479748743517669d2ce8ee10be7401>
- python38Packages.privacyidea <https://gist.github.com/169df610fd7303f8b7a96a30a0b07eee>
- python39Packages.flask_migrate <https://gist.github.com/57650c2efd73dfc18b7ed48556715fe8>
- python39Packages.ihatemoney <https://gist.github.com/225e17ffa761bfe8389c2770d966045f>
- python39Packages.privacyidea <https://gist.github.com/27cbb712c2125f9555b0203e56d35e00>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/flask-migrate/default.nix:20:3:
```
   |
20 |   meta = with lib; {
   |   ^
```
