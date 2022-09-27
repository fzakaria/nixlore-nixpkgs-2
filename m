From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ocamlPackages.git: 3.5.0 -> 3.9.1
Date: Tue, 27 Sep 2022 18:26:33 +0000
Message-ID: <188389.c1259892304@nixpkgs.nixlore.dev>
In-Reply-To: <188389@nixpkgs.nixlore.dev>
References: <188389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188389#issuecomment-1259892304
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At `git-unix`:

Not listed in [opam](https://github.com/ocaml/opam-repository/blob/master/packages/git-unix/git-unix.3.9.1/opam) (shouldn't be included?):
* mmap
* cohttp-lwt-unix

Not listed in META: (Should be `buildInputs`?)
* uri
* mtime
