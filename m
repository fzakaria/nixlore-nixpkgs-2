From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Thu, 09 Nov 2023 02:34:52 +0000
Message-ID: <225513.c1803070375@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1803070375
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also didn't notice if the generated packages' `meta` is being populated (urls, licenses, platforms). Is there a way to infer from Julia's metadata whether the package contains any prebuilt binaries? We might want to put an unconditional [`sourceProvenance = binaryNativeCode`](https://nixos.org/manual/nixpkgs/unstable/#sec-meta-sourceProvenance) otherwise
