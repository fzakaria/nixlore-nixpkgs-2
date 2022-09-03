From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm*: Fix core usage & remove progress bar in tests
Date: Sat, 03 Sep 2022 09:09:01 +0000
Message-ID: <188540.r1095483175@nixpkgs.nixlore.dev>
In-Reply-To: <188540@nixpkgs.nixlore.dev>
References: <188540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188540#pullrequestreview-1095483175
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please also update `pkgs/development/compilers/llvm/git/` (important as this will be used as basis/template when packaging new LLVM major versions).
I think we should probably also set `--no-progress-bar` by default, if you don't mind. I suppose this doesn't work anyway since the Nix build doesn't run interactively and it might be required on Darwin?

Apart from that this LGTM, thanks :)
And thanks for the commit message (feel free to also include the URLs - I use Markdown references like in 20b2f59523a5afaf8f8bc011e945adc754874739 or d932886d6ea5b4e5bf07247e54c29f77b9b69a20 - but it's fine either way).
