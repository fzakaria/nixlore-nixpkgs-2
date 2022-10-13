From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia-x11: 495.46 -> 520.56.06
Date: Thu, 13 Oct 2022 13:37:36 +0000
Message-ID: <195778.c1277630426@nixpkgs.nixlore.dev>
In-Reply-To: <195778@nixpkgs.nixlore.dev>
References: <195778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195778#issuecomment-1277630426
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't realize the builder just installs all the `*.so` files in the distribution.
Although that might still not be enough because it looks like the soname is `libcudadebugger.so.1`, so applications that want to use it might not be able to locate it under that name.
