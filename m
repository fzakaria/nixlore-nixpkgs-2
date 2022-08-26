From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-08-25
Date: Fri, 26 Aug 2022 07:45:07 +0000
Message-ID: <188284.c1228166335@nixpkgs.nixlore.dev>
In-Reply-To: <188284@nixpkgs.nixlore.dev>
References: <188284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188284#issuecomment-1228166335
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `python3.pkgs.graphviz` and `python3.pkgs.pygraphviz` both fail in `test_render` @dotlambda 
  https://hydra.nixos.org/build/188590842
  bisected to https://github.com/NixOS/nixpkgs/pull/188175 and reported upstream
- [x] `python3.pkgs.moto` fails multiple tests due to incompatible werkzeug upgrade
  https://hydra.nixos.org/build/188714289
