From: "caryoscelus" <caryoscelus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fftw3.dev: cmake files incomplete
Date: Thu, 15 May 2025 22:32:06 +0000
Message-ID: <240346.c2885195376@nixpkgs.nixlore.dev>
In-Reply-To: <240346@nixpkgs.nixlore.dev>
References: <240346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240346#issuecomment-2885195376
X-GitHub-Login: caryoscelus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually I should say that after tweaking a bit (*) I managed to get it working so possibly this issue have already been fixed by applying that patch at https://github.com/NixOS/nixpkgs/commit/7a40fdc288e69ba94947c1c4ec29c0f24e461eef ?

(*): apparently I needed fftw3f (i.e. single precision version) so using "(fftw.override { precision = "single"; })" in my shell.nix resolved issue
