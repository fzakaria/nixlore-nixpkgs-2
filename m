From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.topology: init
Date: Mon, 17 May 2021 06:39:50 +0000
Message-ID: <122365.c842045182@nixpkgs.nixlore.dev>
In-Reply-To: <122365@nixpkgs.nixlore.dev>
References: <122365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122365#issuecomment-842045182
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siraben  Looks like you are missing a dependency in the library `coq-community/zorns-lemma` cf the library's [opam file](https://github.com/coq-community/topology/blob/v8.12.0/coq-topology.opam) or [meta.yml file](https://github.com/coq-community/topology/blob/v8.12.0/meta.yml#L43-L46)
