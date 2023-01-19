From: "locallycompact" <locallycompact@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcWithPackages environment doesn't build with integer-simple
Date: Thu, 19 Jan 2023 13:30:44 +0000
Message-ID: <153319.c1396979240@nixpkgs.nixlore.dev>
In-Reply-To: <153319@nixpkgs.nixlore.dev>
References: <153319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153319#issuecomment-1396979240
X-GitHub-Login: locallycompact
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this error again using ghcHEAD.withPackages.
  
  ```
         > propagated-build-inputs: /nix/store/0dfk2vhxr3m1rsd42nlbl6gb67frqvdc-lens-5.2/nix-support/propagated-build-inputs
       > /nix/store/vxsirk4xqaj4m7sij4gshz8gcss03zmi-adjunctions-4.4.2/nix-support:
       > propagated-build-inputs: /nix/store/0dfk2vhxr3m1rsd42nlbl6gb67frqvdc-lens-5.2/nix-support/propagated-build-inputs
       > /nix/store/66v6g3xy5xw58z08cgl7bagj9adazkxi-invariant-0.6/nix-support:
       > propagated-build-inputs: /nix/store/0dfk2vhxr3m1rsd42nlbl6gb67frqvdc-lens-5.2/nix-support/propagated-build-inputs
       > /nix/store/rdga81w7k42j01y4sf400bgxp7shicwp-primitive-0.7.4.0/nix-support:
       > propagated-build-inputs: /nix/store/0dfk2vhxr3m1rsd42nlbl6gb67frqvdc-lens-5.2/nix-support/propagated-build-inputs
       > /nix/store/zjzwf9c738nngmb3y2qjydcm16lbwy6k-vector-stream-0.1.0.0/nix-support:
       > propagated-build-inputs: /nix/store/0dfk2vhxr3m1rsd42nlbl6gb67frqvdc-lens-5.2/nix-support/propagated-build-inputs
       > rm: cannot remove '/nix/store/d6rf4q2v5xm5fdi9x9vl98s9xw87i9lr-ghc-9.7.20221224-with-packages/lib/ghc-9.7.20221224/package.conf.d/package.cache.lock': No such file or directory
```
