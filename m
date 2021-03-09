From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issue with maturinBuildHook during cross-compilation
Date: Tue, 09 Mar 2021 19:59:54 +0000
Message-ID: <115601.c794380518@nixpkgs.nixlore.dev>
In-Reply-To: <115601@nixpkgs.nixlore.dev>
References: <115601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115601#issuecomment-794380518
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You've included a Python interpreter in your build? Did you add it to `nativeBuildInputs` or `buildInputs`?
I see now https://github.com/rmcgibbo/pyfst/blob/master/default.nix which has `pythonX`. Note `buildPythonPackage` adds an interpreter to `nativeBuildInputs` already.
