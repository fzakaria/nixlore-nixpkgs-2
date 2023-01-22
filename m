From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix ocaml packages.megam
Date: Sun, 22 Jan 2023 14:09:59 +0000
Message-ID: <212039.r1264777593@nixpkgs.nixlore.dev>
In-Reply-To: <212039@nixpkgs.nixlore.dev>
References: <212039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212039#pullrequestreview-1264777593
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the first commit: does the behavior of the `megam` binary depends on the version of OCaml that is used for building it? If not, then please leave the `mega` attribute out of the `ocamlPackages` set.
