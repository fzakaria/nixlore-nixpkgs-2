From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildRustPackage: remove git from nativeBuildInputs
Date: Tue, 13 Dec 2022 18:32:45 +0000
Message-ID: <205809.c1349494949@nixpkgs.nixlore.dev>
In-Reply-To: <205809@nixpkgs.nixlore.dev>
References: <205809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205809#issuecomment-1349494949
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: anonymous function at /home/raphi/nixpkgs/pkgs/build-support/rust/build-rust-package/default.nix:1:1 called with unexpected
argument 'git'

       at /home/raphi/nixpkgs/lib/customisation.nix:72:16:

           71|     let
           72|       result = f origArgs;
             |                ^
           73|
       Did you mean lib?
```
Need to remove [this line](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/rust/make-rust-platform.nix#L16) form make-rust-platform.nix
