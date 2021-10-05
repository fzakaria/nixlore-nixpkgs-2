From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prowlarr: init at 0.1.1.978
Date: Tue, 05 Oct 2021 14:47:41 +0000
Message-ID: <136039.c934480276@nixpkgs.nixlore.dev>
In-Reply-To: <136039@nixpkgs.nixlore.dev>
References: <136039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136039#issuecomment-934480276
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome, so let's get this PR in order. To merge I need:

- 1 commit `maintainers: add <yourname>`
- 1 commit `prowlarr: init at <version>` for the package
- 1 commit `nixos/prowlarr: init` for the module
  - the release note changes belongs to the module
- 1 commit `nixos/tests/prowlarr: init` for the test
  - in which you add the `passthru.tests` option to the package

And let's discuss if we can simplify this alot with `DynamicUser` and `StateDirectory`. This is systemd hardening 101. :wink:
