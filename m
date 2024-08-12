From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgweather: enable introspection on cross builds
Date: Mon, 12 Aug 2024 09:38:04 +0000
Message-ID: <251956.c2283512831@nixpkgs.nixlore.dev>
In-Reply-To: <251956@nixpkgs.nixlore.dev>
References: <251956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251956#issuecomment-2283512831
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin revisiting this a year later, i enabled introspection for all builds, regardless of endianness. i'm not sure why i thought endianness would be an issue when i made this. either way, if introspection _is_ broken for big-endian build -> little-endian host, then they're no worse off with this patch than without it.
