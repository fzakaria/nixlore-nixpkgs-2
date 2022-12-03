From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocm-opencl-runtime: "Output limit exceeded" on Hydra
Date: Sat, 03 Dec 2022 14:45:04 +0000
Message-ID: <203949.c1336174287@nixpkgs.nixlore.dev>
In-Reply-To: <203949@nixpkgs.nixlore.dev>
References: <203949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203949#issuecomment-1336174287
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad, that error would be different if it were the amount of lines.
This is strange, nothing has changed except for adding ``clang-tools-extra``.
I haven't tested closure sizes for the difference, but it shouldn't be above the output limit (4.7GiB IIRC).
Looking at some of the other similar errors it's possible this may be a memory error while compressing.
