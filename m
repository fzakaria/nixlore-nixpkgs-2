From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxKernel.packages.linux_6_1.zfs: unreproducible kernel modules
Date: Tue, 28 Mar 2023 16:08:43 +0000
Message-ID: <223584.c1487214151@nixpkgs.nixlore.dev>
In-Reply-To: <223584@nixpkgs.nixlore.dev>
References: <223584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223584#issuecomment-1487214151
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked diffoscope.

Kernel modules seems to express BTF sections reorderings only? I didn't notice new symbols between the two derivations.
