From: "caryoscelus" <caryoscelus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fftw3.dev: cmake files incomplete
Date: Wed, 14 May 2025 12:36:35 +0000
Message-ID: <240346.c2880059136@nixpkgs.nixlore.dev>
In-Reply-To: <240346@nixpkgs.nixlore.dev>
References: <240346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240346#issuecomment-2880059136
X-GitHub-Login: caryoscelus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

found this issue trying to build paulxstretch. CMake outputs

> CMake Error at CMakeLists.txt:441 (message):
>  fftw3f library not found, please install libfftw3f develop package

since https://github.com/FFTW/fftw3/issues/130 has been resolved, could it be possible that it can now be fixed in Nix as well?
