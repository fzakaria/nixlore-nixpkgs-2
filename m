From: "hauleth" <hauleth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Elixir LS is being built with incorrect OTP version when overriding elixir input
Date: Wed, 28 Jul 2021 13:01:57 +0000
Message-ID: <131815.c888289979@nixpkgs.nixlore.dev>
In-Reply-To: <131815@nixpkgs.nixlore.dev>
References: <131815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131815#issuecomment-888289979
X-GitHub-Login: hauleth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not use `pkgs.beam.packages.erlangR23` as a root for all packages? There you should be able use `erlang`, `elixir_1_11` and `elixir-ls` without any major problems.
