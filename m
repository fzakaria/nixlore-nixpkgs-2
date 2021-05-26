From: "utsl42" <utsl42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.ocamlPackages.ocaml: -r and -pie may not be used together
Date: Wed, 26 May 2021 20:02:28 +0000
Message-ID: <124476.c849079643@nixpkgs.nixlore.dev>
In-Reply-To: <124476@nixpkgs.nixlore.dev>
References: <124476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124476#issuecomment-849079643
X-GitHub-Login: utsl42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There appear to be multiple linker bugs affecting at least Rust and GHC with Musl . Both bfd or gold had issues, gold seems a little worse. I would suggest trying lld, it may fix it.
