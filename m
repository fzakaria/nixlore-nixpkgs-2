From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: strictDeps breaks libs in checkInputs
Date: Sun, 27 Feb 2022 10:47:47 +0000
Message-ID: <161570.c1053487129@nixpkgs.nixlore.dev>
In-Reply-To: <161570@nixpkgs.nixlore.dev>
References: <161570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161570#issuecomment-1053487129
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

needing extra libs to run tests is not isolated to ocaml. For example presage fails to find cppunit with strictDeps = true (it does not fail the build, but does not run unit tests). If I add cppunit to buildInputs, ./configure finds cppunit. Also not all ocaml packages are using dune, many of them are still using plain mkDerivation.
