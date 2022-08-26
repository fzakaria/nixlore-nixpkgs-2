From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.pbkdf: 1.1.0 -> 1.2.0
Date: Fri, 26 Aug 2022 12:48:17 +0000
Message-ID: <180725.c1228446801@nixpkgs.nixlore.dev>
In-Reply-To: <180725@nixpkgs.nixlore.dev>
References: <180725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180725#issuecomment-1228446801
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed one thing:
It was not possible to solve META version here because we are getting the sources from a `tag` and not from a `release`, which is unavailable for `1.2.0`. It should have been: [pbkdf-1.1.0.tbz](https://github.com/abeaumont/ocaml-pbkdf/releases/download/1.1.0/pbkdf-1.1.0.tbz) (but 1.2.0)
Notice the `.tbz`.
Anyway, I guess there is nothing more to do then.
