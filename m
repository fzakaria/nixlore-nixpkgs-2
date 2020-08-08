From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some builds fail with invalid gcc flag "-Xarch_x86_64" (Linux+CMake+PCH)
Date: Sat, 08 Aug 2020 10:27:05 +0000
Message-ID: <94905.c670856037@nixpkgs.nixlore.dev>
In-Reply-To: <94905@nixpkgs.nixlore.dev>
References: <94905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94905#issuecomment-670856037
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej I had a quick look at the Git history of CMake and https://gitlab.kitware.com/cmake/cmake/-/commit/f593b354da2e9637e9b869688934f0ba2544ebed?expanded=1#6c9f77aa6e8d69a3b0b3ddcff14fb5312faa7b5a_2457_2469 seems like a good candidate.

Anyway, thanks a lot for investigating this :heart: :)
