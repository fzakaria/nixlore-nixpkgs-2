From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubports-click: init at 22-02-2023
Date: Sat, 25 Feb 2023 11:14:23 +0000
Message-ID: <218182.c1445057973@nixpkgs.nixlore.dev>
In-Reply-To: <218182@nixpkgs.nixlore.dev>
References: <218182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218182#issuecomment-1445057973
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit should also have the package name `ubports-click` to match the top-level attribute. Using the wrong one confuses OfBorg:

- OfBorg / click, click.passthru.tests on x86_64-darwin:
  ```
  copying path '/nix/store/inmh606jn1vdg3anyrnskvnjp39vmvah-click-0.4.2' from 'https://cache.nixos.org'...
  /nix/store/inmh606jn1vdg3anyrnskvnjp39vmvah-click-0.4.2
  ```

- OfBorg / click, click.passthru.tests on aarch64-linux:
  ```
  error: Package ‘click-0.4.2’ in /var/lib/gc-of-borg/nix-test-rs-9/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-9/pkgs/applications/networking/cluster/click/default.nix:21 is not supported on ‘aarch64-linux’, refusing to evaluate.
  ```
