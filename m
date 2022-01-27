From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: 0.3.43 -> 0.3.45
Date: Thu, 27 Jan 2022 19:46:03 +0000
Message-ID: <157039.c1023579677@nixpkgs.nixlore.dev>
In-Reply-To: <157039@nixpkgs.nixlore.dev>
References: <157039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157039#issuecomment-1023579677
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build complains about a reference cycle betwen the lib and jack outputs, but the only references I found were `$jack/lib/libjack*.so -> $lib/lib/pipewire/libpipewire.so`
