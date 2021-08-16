From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: patch CVE-2021-33815 and CVE-2021-38114
Date: Mon, 16 Aug 2021 19:38:25 +0000
Message-ID: <134274.c899768446@nixpkgs.nixlore.dev>
In-Reply-To: <134274@nixpkgs.nixlore.dev>
References: <134274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134274#issuecomment-899768446
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, general question - should https://github.com/NixOS/nixpkgs/blob/4fbd95622e6d9ec68d3f9c69abb882d2273ebb17/pkgs/development/libraries/ffmpeg-full/default.nix#L247 be updated to also inherit `patches`? Otherwise our `ffmpeg-full` is going unpatched.
