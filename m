From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lutris fails with `No such file or directory` when installing something
Date: Sun, 12 Sep 2021 12:38:39 +0000
Message-ID: <137367.c917628425@nixpkgs.nixlore.dev>
In-Reply-To: <137367@nixpkgs.nixlore.dev>
References: <137367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137367#issuecomment-917628425
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @lovewestlundgotby! You should be installing `lutris` instead of `lutris-unwrapped`.

`lutris` wraps `lutris-unwrapped` in an fhs-emulated container so you can run those executables.

I'm kind of curious, why did you try the unwrapped variant? Maybe something can be done to make this clearer for people new to Nix?

Here's a short description of `buildFHSUserEnv` in the Nixpkgs manual, if you want to know more about it: https://nixos.org/manual/nixpkgs/stable/#sec-fhs-environments.
