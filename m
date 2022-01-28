From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman: make work on darwin
Date: Fri, 28 Jan 2022 12:30:41 +0000
Message-ID: <157134.c1024170697@nixpkgs.nixlore.dev>
In-Reply-To: <157134@nixpkgs.nixlore.dev>
References: <157134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157134#issuecomment-1024170697
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also the podman maintainers have previously discussed this sort of patching and we really don't want to carry what will basically be a permanent patch. 

It may not seem like much to add a patch but needing to keep the `podman`, etc ecosystem in sync and up to date makes permanent patching problematic.

~~`podman` used find `gvproxy` from `$PATH` until upstream changed it to what was basically the worst possible option for us, it would really be for the best that it get resolved upstream.~~ Disregard, got mixed up between `gvproxy` and `qemu`.
