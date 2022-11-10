From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use HIP/ROCM with Blender on a 5600G
Date: Thu, 10 Nov 2022 11:41:36 +0000
Message-ID: <200467.c1310160142@nixpkgs.nixlore.dev>
In-Reply-To: <200467@nixpkgs.nixlore.dev>
References: <200467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200467#issuecomment-1310160142
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We patch our blender for HIP support, so if you want to use unpatched blender, you need to make `/opt/rocm/hip` available in a chroot or so. https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/blender/default.nix#L91-L94

I think I can workaround it using systemd-tmpfiles. Isn't it overridable by an environment variable?
