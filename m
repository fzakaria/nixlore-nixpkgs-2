From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia drivers with linuxPackages_latest
Date: Tue, 21 Mar 2023 18:22:07 +0000
Message-ID: <221035.c1478386427@nixpkgs.nixlore.dev>
In-Reply-To: <221035@nixpkgs.nixlore.dev>
References: <221035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221035#issuecomment-1478386427
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, generally nvidia makes sure the linux drivers are compatible by the time a new kernel release is published which then gets pushed to `nixos-unstable`.

Ideally the nvidia driver would be backported just like the latest kernels are, but that is very likely to cause incompatibilities between the kernel and the `/run/opengl-driver` binaries that stable users wouldn't expect.
