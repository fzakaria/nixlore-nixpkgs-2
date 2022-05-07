From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: After zlib 1.2.12 upgrade, rustc spams '-zlib-1.2.12/lib/libz.so.1: no version information available'
Date: Sat, 07 May 2022 05:17:08 +0000
Message-ID: <166957.c1120136942@nixpkgs.nixlore.dev>
In-Reply-To: <166957@nixpkgs.nixlore.dev>
References: <166957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166957#issuecomment-1120136942
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ack, never-mind, I found a straggler in `~/.rustup` that I didn't delete, it went away after cleaning that up.
