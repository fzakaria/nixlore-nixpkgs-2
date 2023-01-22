From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cachix,hercules-ci-{agent,cnix-expr,cnix-store}: bump nix pin to 2_12
Date: Sun, 22 Jan 2023 20:17:45 +0000
Message-ID: <208233.c1399596528@nixpkgs.nixlore.dev>
In-Reply-To: <208233@nixpkgs.nixlore.dev>
References: <208233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208233#issuecomment-1399596528
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> {
>       nixVersions.stable =

This is the same as `nixVersions = { stable = ...; }`, which removes the other versions.
When doing overrides in a nested attribute set, do something like `nixVersions = super.nixVersions // { stable = ...; }`
