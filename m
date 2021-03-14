From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macvim: fix configuration
Date: Sun, 14 Mar 2021 16:43:44 +0000
Message-ID: <116293.c798938892@nixpkgs.nixlore.dev>
In-Reply-To: <116293@nixpkgs.nixlore.dev>
References: <116293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116293#issuecomment-798938892
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildEnv should take nativeBuildInputs instead. It should as easy as adding nativeBuildInputs to here https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/buildenv/default.nix#L40 and https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/buildenv/default.nix#L56. Please try that instead and if it is none trivial we can come back to this revert.
