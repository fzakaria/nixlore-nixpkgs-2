From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.backendStdenv: mismatch with stdenv causes libstdc++ errors
Date: Tue, 28 Mar 2023 19:31:03 +0000
Message-ID: <220341.c1487486272@nixpkgs.nixlore.dev>
In-Reply-To: <220341@nixpkgs.nixlore.dev>
References: <220341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220341#issuecomment-1487486272
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another failure: easyocr.
I'm beginning to think that package-level overrides are less sustainable than rebuilding the entire nixpkgs with a compatible stdenv

IIRC stdenv's GCC is gcc12 and cudaPackages_12 is also gcc12... could we fix these errors by upgrading cudaPackages to cudaPackages_12?
