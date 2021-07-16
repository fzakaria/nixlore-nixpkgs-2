From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtiff: 4.2.0 -> 4.3.0; adopt
Date: Fri, 16 Jul 2021 11:11:25 +0000
Message-ID: <129687.c881369566@nixpkgs.nixlore.dev>
In-Reply-To: <129687@nixpkgs.nixlore.dev>
References: <129687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129687#issuecomment-881369566
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libtiff regressed on aarch64-darwin: https://hydra.nixos.org/build/147843844
EDIT: and that naturally caused lots of transitive failures. /cc #129506
