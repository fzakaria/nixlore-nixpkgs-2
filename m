From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mixxx not detecting JACK as an audio backend when PipeWire with JACK emulation is running
Date: Mon, 31 Jan 2022 17:29:08 +0000
Message-ID: <157529.c1026028019@nixpkgs.nixlore.dev>
In-Reply-To: <157529@nixpkgs.nixlore.dev>
References: <157529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157529#issuecomment-1026028019
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it work if you launch it from a terminal as `pw-jack mixxx`? It might be linking directly to the real libjack such that pipewire can't replace it via LD_LIBRARY_PATH, or the wrapper might be overriding the library path.
