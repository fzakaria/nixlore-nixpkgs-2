From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add step-ca test
Date: Sat, 12 Feb 2022 22:22:42 +0000
Message-ID: <145695.c1037529770@nixpkgs.nixlore.dev>
In-Reply-To: <145695@nixpkgs.nixlore.dev>
References: <145695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145695#issuecomment-1037529770
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is the only use of `passthru.tests` in `nixos/modules/`, is it a deliberate choice or a mistake? Isn't the `passthru.tests` in `pkgs/tools/security/step-ca/default.nix` [enough](https://github.com/NixOS/nixpkgs/pull/159187#issuecomment-1037224924)? Thanks in advance for your time.
