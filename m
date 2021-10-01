From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adoptopenjdk: add 17.0.0
Date: Fri, 01 Oct 2021 10:29:01 +0000
Message-ID: <140116.c932111548@nixpkgs.nixlore.dev>
In-Reply-To: <140116@nixpkgs.nixlore.dev>
References: <140116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140116#issuecomment-932111548
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should add separate `temurin` (and maybe `semeru`) package.

1. Add `temurin` (and maybe `semeru`) package.
2. Add `adoptopenjdk-hotspot-bin-17` and `adoptopenjdk-jre-hotspot-bin-17` to `pkgs/top-level/aliases.nix` that `throw` an error.

If it is burden, I will do it on the next weekend.
