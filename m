From: "jbalme" <jbalme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam games fail to start with "Couldn't find matching GLX visual"
Date: Sat, 12 Dec 2020 03:35:07 +0000
Message-ID: <106503.c743694732@nixpkgs.nixlore.dev>
In-Reply-To: <106503@nixpkgs.nixlore.dev>
References: <106503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106503#issuecomment-743694732
X-GitHub-Login: jbalme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Setting `LD_LIBRARY_PATH=/run/opengl-driver-32/lib` before opening `steam` didn't seem to help. (Does Steam not let games inherit environment variables?)

Nix runs Steam in a FHS environment, and I'm not sure if that passes through. I'll tinker with it in a bit.
