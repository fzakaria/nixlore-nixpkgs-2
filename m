From: "sengaya" <sengaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.ansible-lint: 6.0.2 -> 6.2.1
Date: Wed, 11 May 2022 20:57:10 +0000
Message-ID: <172564.c1124287860@nixpkgs.nixlore.dev>
In-Reply-To: <172564@nixpkgs.nixlore.dev>
References: <172564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172564#issuecomment-1124287860
X-GitHub-Login: sengaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build it, but it fails because pytest is only available in [version 7.1.1](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pytest/default.nix#L26) while ansible-lint needs [version 7.1.2](https://github.com/ansible/ansible-lint/blob/v6.1.0/requirements.txt#L61).
