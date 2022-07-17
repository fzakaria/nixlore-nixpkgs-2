From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] criterion: 2.3.3 -> 2.4.1, used prebuilt packge
Date: Sun, 17 Jul 2022 11:35:33 +0000
Message-ID: <181765.c1186490948@nixpkgs.nixlore.dev>
In-Reply-To: <181765@nixpkgs.nixlore.dev>
References: <181765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181765#issuecomment-1186490948
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-reading a bit, you mentioned "bad includes", could you clarify?

The headers are **not** in the default output (`out`), but in `dev`. Make sure to have both in your dev environment.

(that's `nix-env -iA nixpkgs.criterion.dev` or `nix-shell -p criterion.dev`)
