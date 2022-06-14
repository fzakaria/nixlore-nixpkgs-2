From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add nvngx.dll and _nvngx.dll to Nvidia proprietary driver package
Date: Tue, 14 Jun 2022 20:19:03 +0000
Message-ID: <177533.c1155672615@nixpkgs.nixlore.dev>
In-Reply-To: <177533@nixpkgs.nixlore.dev>
References: <177533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177533#issuecomment-1155672615
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, they need to be in the directory `./nvidia/wine` relative to the `libGLX_nvidia.so` shared library. Proton uses `dlopen` and `readlink` to locate the DLLs.
