From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml_extlib: 1.7.7 -> 1.7.8
Date: Thu, 21 Jan 2021 19:11:52 +0000
Message-ID: <110374.c764873043@nixpkgs.nixlore.dev>
In-Reply-To: <110374@nixpkgs.nixlore.dev>
References: <110374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110374#issuecomment-764873043
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anmonteiro Seems like this beak google-drive-ocamlfuse as [mentioned in the linked thread](https://github.com/ocaml/opam-repository/pull/17998#issuecomment-763295374). This probably could be fixed by packaging [extlib-compat](https://github.com/ocaml/opam-repository/pull/17999) and using it for google-drive-ocamlfuse.
