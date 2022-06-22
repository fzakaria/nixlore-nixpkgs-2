From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv/make-derivation: check that all inputs are of an appropriate type
Date: Wed, 22 Jun 2022 07:47:45 +0000
Message-ID: <157106.c1162767064@nixpkgs.nixlore.dev>
In-Reply-To: <157106@nixpkgs.nixlore.dev>
References: <157106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157106#issuecomment-1162767064
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! I apologize for reviving this thread but thought it was the most appropriate entry point. I appreciate this change and just bumped into this error message:
```
error: Dependency is not of a valid type: element 11 of propagatedBuildInputs for PACKAGE
```

It took me a while to find out what element 11 is, especially since I am using
input form derivation (callCabal2nix).

Is it possible to print the name of the element?

I found https://github.com/NixOS/nixpkgs/issues/24462, where the name is shown
(listing attributes is of course too verbose).

Thank you!
