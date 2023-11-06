From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add per-user groups by default
Date: Mon, 06 Nov 2023 11:23:23 +0000
Message-ID: <199705.c1794604619@nixpkgs.nixlore.dev>
In-Reply-To: <199705@nixpkgs.nixlore.dev>
References: <199705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199705#issuecomment-1794604619
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you could factor `lib.versionAtLeast nixosConfig.system.stateVersion "23.11"` into an option default, e.g. `users.solitaryByDefault` or something, we can set a fixed value for that `macos-builder.nix`, thereby avoiding `stateVersion`.
