From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/security/wrappers: simplifications and a fix for #98863
Date: Wed, 16 Nov 2022 18:55:44 +0000
Message-ID: <199599.c1317517041@nixpkgs.nixlore.dev>
In-Reply-To: <199599@nixpkgs.nixlore.dev>
References: <199599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199599#issuecomment-1317517041
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I implemented reading `/proc/self/exe` to get the program name but it actually does not work for setgid binaries: https://github.com/NixOS/nixpkgs/commit/0c547bbba94637a3eaf9bfe4a55bd3a21eef71ea
>They cannot open `/proc/self/exe`.

Ouch. OK, I am stupid for not understanding this problem (not everyone is allowed to read /proc/self/exe) does indeed happen (without strange configuration, just on Nixpkgs kernels)…
