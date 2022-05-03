From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binfmt armv7 not working on aarch64 linux on Apple M1 CPU
Date: Tue, 03 May 2022 13:35:42 +0000
Message-ID: <171297.c1116106052@nixpkgs.nixlore.dev>
In-Reply-To: <171297@nixpkgs.nixlore.dev>
References: <171297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171297#issuecomment-1116106052
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should remove this "magic" choice? And if the user specifies that he wants e.g. `boot.binfmt.emulatedSystems = ["armv7l-linux" "aarch64-linux"];` will get qemu-arm and qemu-aarch64.
