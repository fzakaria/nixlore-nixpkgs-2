From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-language-server: 2.4.1 -> 2.5.0
Date: Mon, 03 Oct 2022 15:14:18 +0000
Message-ID: <194221.c1265620013@nixpkgs.nixlore.dev>
In-Reply-To: <194221@nixpkgs.nixlore.dev>
References: <194221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194221#issuecomment-1265620013
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

running nixpkgs-review locally on linux x86-64 failed with

```
error: builder for '/nix/store/j3hpnkwzpsb713sl0917zbmwzqc48kqb-elm-doc-preview-5.0.5.drv' failed with exit code 1;
       last 10 log lines:
       > npm ERR! errno ENOENT
       > npm ERR! bufferutil@4.0.6 install: `node-gyp-build`
       > npm ERR! spawn ENOENT
       > npm ERR!
       > npm ERR! Failed at the bufferutil@4.0.6 install script.
       > npm ERR! This is probably not a problem with npm. There is likely additional logging output above.
       > 
       > npm ERR! A complete log of this run can be found in:
       > npm ERR!     /build/.npm/_logs/2022-10-03T15_11_20_649Z-debug.log
       > 
       For full logs, run 'nix log /nix/store/j3hpnkwzpsb713sl0917zbmwzqc48kqb-elm-doc-preview-5.0.5.drv'.
error: builder for '/nix/store/sd36fai03apwqmjz4sldmxd597hshci1-elm-pages-2.1.11.drv' failed with exit code 1;
       last 10 log lines:
       > npm ERR! errno ENOENT
       > npm ERR! bufferutil@4.0.6 install: `node-gyp-build`
       > npm ERR! spawn ENOENT
       > npm ERR!
       > npm ERR! Failed at the bufferutil@4.0.6 install script.
       > npm ERR! This is probably not a problem with npm. There is likely additional logging output above.
       > 
       > npm ERR! A complete log of this run can be found in:
       > npm ERR!     /build/.npm/_logs/2022-10-03T15_11_34_391Z-debug.log
       > 
       For full logs, run 'nix log /nix/store/sd36fai03apwqmjz4sldmxd597hshci1-elm-pages-2.1.11.drv'.
error: 2 dependencies of derivation '/nix/store/q5lvplgpq98gf377i8canfv0scrjpi2j-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/194221

2 packages failed to build:
elmPackages.elm-doc-preview elmPackages.elm-pages

8 packages built:
elmPackages.create-elm-app elmPackages.elm-git-install elmPackages.elm-language-server elmPackages.elm-live elmPackages.elm-optimize-level-2 elmPackages.elm-review elmPackages.elm-test elmPackages.elm-upgrade
```

I'm going to test if the same issue exists in master already of if it's regression.
