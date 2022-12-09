From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcamera: 0.0.1 -> 0.0.2
Date: Fri, 09 Dec 2022 11:56:22 +0000
Message-ID: <204753.c1344217034@nixpkgs.nixlore.dev>
In-Reply-To: <204753@nixpkgs.nixlore.dev>
References: <204753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204753#issuecomment-1344217034
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also recommend picking up https://git.libcamera.org/libcamera/libcamera.git/commit/?id=96ed45b9711e5c70afc4f91eab0ed657ccfb9695 on top of  0.0.2 as it fixes a crash which takes down the entire audio stack since Pipewire is now integrated into libcamera.
