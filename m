From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] ROCm packages
Date: Tue, 20 Dec 2022 02:39:28 +0000
Message-ID: <197885.c1358762281@nixpkgs.nixlore.dev>
In-Reply-To: <197885@nixpkgs.nixlore.dev>
References: <197885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197885#issuecomment-1358762281
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last few packages with a ROCm version are gonna be put into a PR soon.
After that, going to work on implementing any missed documention, ``impureTests``, and ``-DAMDGPU_TARGETS``.
Then, after that, one final possible rocm-related (not anything like ``lit`` this time) rebuild with cleanup/optimization/better patchelf for all the rocm packages with everything I've learned.
Then, finally, pytorch and tensorflow.
