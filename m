From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: replaceStdenv & pyhton & old gccStdenv & gcc10Stdenv
Date: Thu, 21 Sep 2023 06:59:35 +0000
Message-ID: <256433.c1728967031@nixpkgs.nixlore.dev>
In-Reply-To: <256433@nixpkgs.nixlore.dev>
References: <256433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256433#issuecomment-1728967031
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, users should be aware that gfortran pulls the gcc that it is compiled with. It is also puzzling from a packager perspective that which gfortran to include in nativeBuildInputs. I think if replaceStdenv adjusts default-gcc-version, the problem might be gone but still top-level gfortran should also be adjusted, an interesting problem.
