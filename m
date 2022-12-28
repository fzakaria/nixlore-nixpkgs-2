From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HIP: can't use GPU with official Tensorflow or PyTorch ROCM containers with Ryzen 5600G
Date: Wed, 28 Dec 2022 01:09:06 +0000
Message-ID: <207109.c1366296263@nixpkgs.nixlore.dev>
In-Reply-To: <207109@nixpkgs.nixlore.dev>
References: <207109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207109#issuecomment-1366296263
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it's not torch itself, the commit, or nixpkgs then, everything as far as torch goes matches up.
I honestly would suggest you take this up with AMD, the closest thing I can think of considering all the errors I've seen would be https://github.com/RadeonOpenCompute/ROCm-Device-Libs.
You're still using the machine with the 5600G right?
