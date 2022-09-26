From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nvidia-ml-py: init 11.515.48
Date: Mon, 26 Sep 2022 13:58:32 +0000
Message-ID: <189028.c1258084830@nixpkgs.nixlore.dev>
In-Reply-To: <189028@nixpkgs.nixlore.dev>
References: <189028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189028#issuecomment-1258084830
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Not quite.~
```
nvmlLib = CDLL("libnvidia-ml.so.1")
```
~needs to hardcode the absolute path to the library.~

---

Nevermind, this is provided by the NVIDIA driver. Still, probably best to hardcode a path to the stub in the cuda toolkit. cc @SomeoneSerge
