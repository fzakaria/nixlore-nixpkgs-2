From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update minizinc, clean expression
Date: Fri, 20 Nov 2020 01:58:03 +0000
Message-ID: <104331.c730796136@nixpkgs.nixlore.dev>
In-Reply-To: <104331@nixpkgs.nixlore.dev>
References: <104331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104331#issuecomment-730796136
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The IDE expression should also be updated to use mkDerivation from libsForQt5.callPackage and not stdenv, this will fix wrapper issues with the IDE.
