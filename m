From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/netboot: repair testing
Date: Fri, 26 Jan 2024 15:43:55 +0000
Message-ID: <228346.c1912274914@nixpkgs.nixlore.dev>
In-Reply-To: <228346@nixpkgs.nixlore.dev>
References: <228346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228346#issuecomment-1912274914
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * enable fine-grained override of each filesystem if they are not completely swapped

This one shouldn't be required anymore since you can set `virtualisation.fileSystems = lib.mkForce { }` now.
