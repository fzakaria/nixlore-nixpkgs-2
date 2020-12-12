From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PCSX2 GUI functions poorly on Sway
Date: Sat, 12 Dec 2020 15:36:02 +0000
Message-ID: <104850.c743773251@nixpkgs.nixlore.dev>
In-Reply-To: <104850@nixpkgs.nixlore.dev>
References: <104850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104850#issuecomment-743773251
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing and reporting back :+1:  Glad to hear that everything worked out, enjoy gaming :)

@GovanifY, @samuelgrf for going forward I suggest to add another derivation. Since full x86_64 support is coming I am in favor of adding `pcsx2_32bit` as another derivation and keep `pcsx2` as is. This should also be included in the backport in https://github.com/NixOS/nixpkgs/pull/104881. Replacing the 32bit build on stable when it actually is not ready without any replacement does not feel right to me. What are your thoughts on this?
