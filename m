From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple SBCL versions load wrong ASDF file
Date: Tue, 13 Apr 2021 15:53:15 +0000
Message-ID: <119343.c818846168@nixpkgs.nixlore.dev>
In-Reply-To: <119343@nixpkgs.nixlore.dev>
References: <119343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119343#issuecomment-818846168
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I have SBCL 2.0.8 installed at the system level, and SBCL 2.1.2 in a project-level `flake.nix`. Running `sbcl` at a toplevel shell works fine, but if I do `nix develop` in my project and run `common-lisp.sh` to have all my `lispPackages` dependencies available, I get an error that SBCL can't load an ASDF `.fasl` file compiled under SBCL 2.0.8.

Could you please
```
echo $PATH
set | grep NIX_LISP
```

in a global shell and inside `nix develop`?
