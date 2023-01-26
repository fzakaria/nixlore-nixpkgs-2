From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: Fix withPackages on darwin with makeBinaryWrapper
Date: Thu, 26 Jan 2023 07:40:37 +0000
Message-ID: <210228.c1404648204@nixpkgs.nixlore.dev>
In-Reply-To: <210228@nixpkgs.nixlore.dev>
References: <210228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210228#issuecomment-1404648204
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good. Could we add `pkgs/development/ruby-modules/with-packages/test.nix` to `ruby.passthru.tests` or something?
