From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-09-28
Date: Sun, 08 Oct 2023 17:20:40 +0000
Message-ID: <257792.c1752109963@nixpkgs.nixlore.dev>
In-Reply-To: <257792@nixpkgs.nixlore.dev>
References: <257792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257792#issuecomment-1752109963
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Madouura might know what can be done about the rocm breakage: https://hydra.nixos.org/build/236770928#tabs-buildsteps

Looks like a couple of the `clang-unwrapped` tests are failing.
You can just delete them in `postPatch` or let it break because #258328 is ready for review and deprecates 5.4.4.
