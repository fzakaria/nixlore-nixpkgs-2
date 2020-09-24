From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dot-merlin-reader: init at 3.4.0
Date: Thu, 24 Sep 2020 06:14:47 +0000
Message-ID: <98603.c698136948@nixpkgs.nixlore.dev>
In-Reply-To: <98603@nixpkgs.nixlore.dev>
References: <98603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98603#issuecomment-698136948
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this need to be part of `ocamlPackages`? I.e, does the version of OCaml used to build the `dot-merlin-reader` binary matters?

If not, please move it out of that set. This will make it easier to use dot-merlin-reader with OCaml < 4.08.
