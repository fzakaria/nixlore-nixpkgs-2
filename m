From: "dman926" <dman926@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Handbrake: Cannot load libnvidia-encode.so.1
Date: Thu, 01 Feb 2024 02:13:04 +0000
Message-ID: <244934.c1920363124@nixpkgs.nixlore.dev>
In-Reply-To: <244934@nixpkgs.nixlore.dev>
References: <244934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244934#issuecomment-1920363124
X-GitHub-Login: dman926
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add, I am facing into the same issue on a linux system using flakes. I initially suspected `stdenv.isLinux` not returning true to include `nv-codec-headers` too, but I can see it does return true by echoing to a file with a ternary.

I wish I could help more, but I'm still pretty new in the Nix world and too unfamiliar with the package process to continue.
