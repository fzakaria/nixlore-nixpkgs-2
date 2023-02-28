From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry2nix: fix override bootstrapped-pip
Date: Tue, 28 Feb 2023 02:50:21 +0000
Message-ID: <218399.c1447489273@nixpkgs.nixlore.dev>
In-Reply-To: <218399@nixpkgs.nixlore.dev>
References: <218399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218399#issuecomment-1447489273
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `python3.pkgs.override` is found in one more place, but I can't tell if a fix is needed.

Let's merge this anyway to unbreak `nixops`.
