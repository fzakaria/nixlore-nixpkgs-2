From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libinput: Fix commands
Date: Wed, 08 Jul 2020 14:32:40 +0000
Message-ID: <92715.c655557789@nixpkgs.nixlore.dev>
In-Reply-To: <92715@nixpkgs.nixlore.dev>
References: <92715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92715#issuecomment-655557789
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer `checkInputs` are subset of `buildInputs` so I do not see a point in moving them there regarding cross-compilation (https://github.com/NixOS/nixpkgs/pull/81858).
