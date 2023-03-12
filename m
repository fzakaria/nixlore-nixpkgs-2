From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meta.mainProgram missing
Date: Sun, 12 Mar 2023 22:08:34 +0000
Message-ID: <219567.c1465312824@nixpkgs.nixlore.dev>
In-Reply-To: <219567@nixpkgs.nixlore.dev>
References: <219567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219567#issuecomment-1465312824
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @7c6f434c, @Uthar, @alyssais

As said above, I am not familiar with lisp, but would setting `meta.mainProgram` to `*-lisp-launcher.sh` make sense?
Would anyone ever run `lispPackages.*` with `nix run` or maybe benefit from it differently?

And what about `lispPackages_new.*`?
```
❯ jq 'map(select(.package | startswith("lispPackages_"))) | length' result
38
```
