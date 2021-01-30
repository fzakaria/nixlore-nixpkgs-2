From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.MathPlanePath: 127 -> 129
Date: Sat, 30 Jan 2021 01:02:56 +0000
Message-ID: <111222.c770126582@nixpkgs.nixlore.dev>
In-Reply-To: <111222@nixpkgs.nixlore.dev>
References: <111222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111222#issuecomment-770126582
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 111222` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and are new build failure:

- perl530Packages.MathPlanePath: log was empty

1 package built:

- perl532Packages.MathPlanePath
```
$ nix --experimental-features nix-command build --no-link --keep-going -f /Users/user/.cache/nixpkgs-review/pr-111222/build.nix  
error: --- Error -----------------------------------------------------------------------------------------------------------------------------------------------------------------------
nixbuilder for '/nix/store/s0vfw2ni1n9zi289f7bkaprhsfx57cvl-perl5.30.3-Math-BigInt-Lite-0.19.drv' failed with exit code 2; last 10 log lines:
Test Summary Report   
-------------------    
t/bigintpm.t            (Wstat: 3072 Tests: 4026 Failed: 12)   
Failed tests:  2938, 2940, 2942, 2958, 2960, 2962, 3038      
3040, 3042, 3058, 3060, 3062                            
Non-zero exit status: 12                               
Files=17, Tests=19313, 20 wallclock secs ( 4.61 usr  1.40 sys + 18.29 cusr  1.73 csys = 26.03 CPU)      
Result: FAIL                                                                     
Failed 1/17 test programs. 12/19313 subtests failed.                       
make: *** [Makefile:866: test_dynamic] Error 255                           
error: --- Error -----------------------------------------------------------------------------------------------------------------------------------------------------------------------
nix1 dependencies of derivation '/nix/store/1miydvw08n68wv90jnmjw2digrygfd0z-perl5.30.3-Math-PlanePath-129.drv' failed to build 
```
