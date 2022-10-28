From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vdirsyncer: fix description
Date: Fri, 28 Oct 2022 16:54:19 +0000
Message-ID: <198247.c1295232790@nixpkgs.nixlore.dev>
In-Reply-To: <198247@nixpkgs.nixlore.dev>
References: <198247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198247#issuecomment-1295232790
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should at least ensure that every option meets the [`NixOption`](https://github.com/NixOS/nixos-search/blob/ba0b05b998d6ff27a3725b45fd0595fc891ba0b9/flake-info/src/data/import.rs#L50) type expected by nixos-search (minus the `name` and `flake` fields).

Going further: https://github.com/NixOS/nixpkgs/issues/141103
