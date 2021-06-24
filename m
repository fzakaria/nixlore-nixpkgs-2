From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmk: 0.0.45 -> 0.0.52
Date: Thu, 24 Jun 2021 19:12:00 +0000
Message-ID: <127863.c867887041@nixpkgs.nixlore.dev>
In-Reply-To: <127863@nixpkgs.nixlore.dev>
References: <127863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127863#issuecomment-867887041
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But is this doable? If it starts to compile build tools from ground up then it will be worthless for newcomers.

I am not following you here. Are you saying that in every invocation of it, the cross toolchains would be rebuilt from scratch?

As far as I remember, Nix caches the built artifacts at `/nix/store`. It would happen once and never more (except maybe in subsequent GCC updates).
