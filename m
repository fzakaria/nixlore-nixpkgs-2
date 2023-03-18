From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pypdf: 3.5.1 -> 3.5.2
Date: Sat, 18 Mar 2023 12:24:05 +0000
Message-ID: <221825.c1474835384@nixpkgs.nixlore.dev>
In-Reply-To: <221825@nixpkgs.nixlore.dev>
References: <221825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221825#issuecomment-1474835384
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 221825` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- sasview

  5 packages built:

- maigret
- python310Packages.pypdf
- python310Packages.xhtml2pdf
- python311Packages.pypdf
- python311Packages.xhtml2pdf

sasview error unrelated:
```
> E   AttributeError: module 'numpy' has no attribute 'float'.
> E   `np.float` was a deprecated alias for the builtin `float`. To avoid this error in existing code, use `float` by itself. Doing this will not modify any behavior and is safe. If you specifically wanted the numpy scalar type, use `np.float64` here.
> E   The aliases was originally deprecated in NumPy 1.20; for more details and guidance see the original release note at:
> E       https://numpy.org/devdocs/release/1.20.0-notes.html#deprecations. Did you mean: 'cfloat'?
