From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/uptermd: init
Date: Thu, 05 May 2022 10:44:36 +0000
Message-ID: <112682.c1118411081@nixpkgs.nixlore.dev>
In-Reply-To: <112682@nixpkgs.nixlore.dev>
References: <112682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112682#issuecomment-1118411081
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Set passthru.tests in the package in the commit introducing the tests.
  ```nix
    passthru.tests = { inherit (nixosTests) uptermd; };
  ```

- The commit message for the test should be `nixos/tests/uptermd: init` and not have a cherry-pick reference to something outside nixpkgs.
