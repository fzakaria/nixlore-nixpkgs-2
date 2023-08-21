From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_16.compiler-rt: fix static build on Darwin
Date: Mon, 21 Aug 2023 05:57:01 +0000
Message-ID: <247066.c1685697475@nixpkgs.nixlore.dev>
In-Reply-To: <247066@nixpkgs.nixlore.dev>
References: <247066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247066#issuecomment-1685697475
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess is it’s failing without the clang 16 stdenv. I probably need to copy whatever logic I’m using there to make sure the sanitizers can still build.
