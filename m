From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dune_3: 3.7.1 -> 3.8.1
Date: Wed, 24 May 2023 10:02:46 +0000
Message-ID: <233595.c1560823097@nixpkgs.nixlore.dev>
In-Reply-To: <233595@nixpkgs.nixlore.dev>
References: <233595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233595#issuecomment-1560823097
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Warning: Coq Language Versions lower than 0.8 have been deprecated in Dune
3.8 and will be removed in an upcoming Dune version.
Error: Coq theory mathcomp is defined twice:
- theory mathcomp in
  /nix/store/97v36hvbxr3wb813xhanprf4777a980k-coq8.17-mathcomp-ssreflect-1.17.0/lib/coq/8.17/user-contrib/mathcomp
- theory mathcomp in
  /nix/store/pzs7p79djznxscpp823wypayp84h6y2m-coq8.17-mathcomp-algebra-1.17.0/lib/coq/8.17/user-contrib/mathcomp
                                    
error: builder for '/nix/store/x399jafxvl625b8yxnx45jicm0ij5bmi-coq8.17-addition-chains-0.6.drv' failed with exit code 1;
```
