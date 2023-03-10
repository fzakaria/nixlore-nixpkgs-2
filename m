From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: add buildPlatformCanExecuteHostPlatform
Date: Fri, 10 Mar 2023 07:56:39 +0000
Message-ID: <220435.c1463411605@nixpkgs.nixlore.dev>
In-Reply-To: <220435@nixpkgs.nixlore.dev>
References: <220435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220435#issuecomment-1463411605
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fun fact: there is only one instance of `canExecute` in `nixpkgs` that checks something other: `pkgs/top-level/all-packages.nix:    if (!stdenv.buildPlatform.canExecute stdenv.targetPlatform) then`. And I am not sure it's correct.
