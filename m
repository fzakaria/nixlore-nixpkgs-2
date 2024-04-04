From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg path of pinentry listed by nixos is not installed ...
Date: Thu, 04 Apr 2024 12:37:07 +0000
Message-ID: <97861.c2037081315@nixpkgs.nixlore.dev>
In-Reply-To: <97861@nixpkgs.nixlore.dev>
References: <97861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97861#issuecomment-2037081315
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `--homedir` still breaks though. If I want to export keys from an external store it starts a `gpg-agent` with `--homedir` set, but not `--pinentry-program`:

You cannot set --homedir when you want to use pinentry. This is an upstream limitation and upstream does not want to fix that issue.

The standard usecase when using programs.gnupg and programs.gnupg.agent is working as expected and should work even better after the pinentry rework on the split package.
