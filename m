From: "misumisumi" <misumisumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vivaldi does not enable "Hardware acceleration" and WebGL.
Date: Mon, 05 Dec 2022 17:36:43 +0000
Message-ID: <204109.c1337808971@nixpkgs.nixlore.dev>
In-Reply-To: <204109@nixpkgs.nixlore.dev>
References: <204109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204109#issuecomment-1337808971
X-GitHub-Login: misumisumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried your solution, but vivaldi have not been work yet in my environment.
I have same issue related to wayland.
Does it depend on the kind of GPU?
I runned under NVIDIA or AMD GPU and used `opengl.extraPackages = with pkgs; [ libvdpau-va-gl vaapiVdpau rocm-opencl-icd # For AMD amdvlk # For AMD ]`
