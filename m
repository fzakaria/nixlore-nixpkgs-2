From: "txt-file" <txt-file@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidiaLegacy340 doesn't compile on nixos 20.03
Date: Fri, 26 Jun 2020 09:57:21 +0000
Message-ID: <91054.c650096049@nixpkgs.nixlore.dev>
In-Reply-To: <91054@nixpkgs.nixlore.dev>
References: <91054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91054#issuecomment-650096049
X-GitHub-Login: txt-file
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl If you tell me how to get the proper SHA256 sums I will try to send a pull request.

https://github.com/NixOS/nixpkgs/blob/5272327b81ed355bbed5659b8d303cf2979b6953/pkgs/os-specific/linux/nvidia-x11/generic.nix#L46 downloads https://download.nvidia.com/XFree86/Linux-x86_64/340.107/NVIDIA-Linux-x86_64-340.107.run which tells me a SHA256 of ```e3e359964ed568008584c4fb2dbcb76b76a848591d1456a783e94dd0c7f6695f```. https://github.com/NixOS/nixpkgs/blob/5272327b81ed355bbed5659b8d303cf2979b6953/pkgs/os-specific/linux/nvidia-x11/default.nix#L47 tells me ```0pv9yv3x0kg9hfkmc50xb54ahxkbnyy2vyy4hj2h0s6m9sb5kqz3``` instead.

@baracoder
