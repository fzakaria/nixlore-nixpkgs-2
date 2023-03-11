From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librsvg: move `vala` to `buildInputs` to fix cross compilation
Date: Sat, 11 Mar 2023 07:55:43 +0000
Message-ID: <220583.c1464855045@nixpkgs.nixlore.dev>
In-Reply-To: <220583@nixpkgs.nixlore.dev>
References: <220583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220583#issuecomment-1464855045
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yup, staging-next cross compiles 👍️

apparently my own patch here only cross-compiles if you have `boot.binfmt.emulatedSystems = [ "aarch64-linux" ]` on the build machine. i didn't realize this property leaks from my system flake into the nixpkgs checkout 🙁
