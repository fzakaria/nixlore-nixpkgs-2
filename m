From: "iagocq" <iagocq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio.pkgs.gsm: 2016-08-25 -> 2021-05-05
Date: Thu, 18 Aug 2022 23:52:10 +0000
Message-ID: <182749.c1220087783@nixpkgs.nixlore.dev>
In-Reply-To: <182749@nixpkgs.nixlore.dev>
References: <182749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182749#issuecomment-1220087783
X-GitHub-Login: iagocq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@billewanick you can build and test it with `nix build --impure --expr 'let gr = (import ./. {}).pkgs.gnuradio3_8; in gr.override { extraPackages = [ gr.pkgs.gsm ]; }'`. It's a bit weird but should work then. Btw you need to cd to the update-gr-gsm nixpkgs or change the import to point to it.
