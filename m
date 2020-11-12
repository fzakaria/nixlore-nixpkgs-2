From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kitty tests fail on Darwin
Date: Thu, 12 Nov 2020 20:04:43 +0000
Message-ID: <103638.c726310995@nixpkgs.nixlore.dev>
In-Reply-To: <103638@nixpkgs.nixlore.dev>
References: <103638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103638#issuecomment-726310995
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a side note, it seems impossible to disable the tests.  I've tried every combination of `overrideAttrs`, `overridePythonAttrs`, `doCheck = false;`, `checkPhase = ":";` before commenting out `checkPhase` in the nixpkgs derivation.
