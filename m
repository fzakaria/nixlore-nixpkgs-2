From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fontconfig: disable by default
Date: Thu, 24 Sep 2020 20:31:09 +0000
Message-ID: <98629.c698572894@nixpkgs.nixlore.dev>
In-Reply-To: <98629@nixpkgs.nixlore.dev>
References: <98629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98629#issuecomment-698572894
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's interesting that `profiles/minimal.nix` contains `environment.noXlibs = mkDefault true;` but `profiles/headless.nix` does not. Perhaps this PR should instead be the introduction of that option assignment to `headless.nix`?
