From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kitty tests fail on Darwin
Date: Thu, 12 Nov 2020 20:22:57 +0000
Message-ID: <103638.c726320896@nixpkgs.nixlore.dev>
In-Reply-To: <103638@nixpkgs.nixlore.dev>
References: <103638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103638#issuecomment-726320896
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a side note, it seems impossible to disable the tests. I've tried every combination of `overrideAttrs`, `overridePythonAttrs`, `doCheck = false;`, `checkPhase = ":";` before commenting out `checkPhase` in the nixpkgs derivation.

It's `doInstallCheck`. Though I wonder why `overridePythonAttrs` didn't work with `doCheck`.
