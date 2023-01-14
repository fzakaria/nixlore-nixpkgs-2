From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-01-05
Date: Sat, 14 Jan 2023 17:11:03 +0000
Message-ID: <209180.c1382859644@nixpkgs.nixlore.dev>
In-Reply-To: <209180@nixpkgs.nixlore.dev>
References: <209180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209180#issuecomment-1382859644
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps `libepoxy` regression on x86_64-darwin is notable, with review-tools reporting 452 builds just because of that.  Log: https://hydra.nixos.org/build/204450990

EDIT: I forgot to say that Hydra reproduced that multiple times and on my machine it wouldn't reproduce at all over multiple attempts.  It might be due to emulation on aarch64, but I'm just guessing.
