From: "adamlwgriffiths" <adamlwgriffiths@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: init at 3.5.0
Date: Wed, 16 Sep 2020 02:25:50 +0000
Message-ID: <98030.c693130721@nixpkgs.nixlore.dev>
In-Reply-To: <98030@nixpkgs.nixlore.dev>
References: <98030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98030#issuecomment-693130721
X-GitHub-Login: adamlwgriffiths
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed the trivial changes you mentioned above.
Still todo (help would be great):
* audio not working
* pkgconfig/raylib.pc paths incorrect

I'd also like to expose the wayland option (Cmake flag `USE_WAYLAND=ON`).
Using [this as a reference](https://github.com/NixOS/nixpkgs/blob/86afe1e4d70eba4df12d0799486c920560903a93/pkgs/applications/misc/bemenu/default.nix) it's not too hard, I've got the option working locally. I don't however have wayland to test with.
Do you know if, when using wayland, you still require the `libX*` libraries as dependencies? Or does `[ wayland wayland-protocols ]` cover that?
