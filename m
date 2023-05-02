From: "GrabbenD" <GrabbenD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sway does not start with Vulkan renderer on AMD GPU
Date: Tue, 02 May 2023 07:45:12 +0000
Message-ID: <229108.c1531029036@nixpkgs.nixlore.dev>
In-Reply-To: <229108@nixpkgs.nixlore.dev>
References: <229108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229108#issuecomment-1531029036
X-GitHub-Login: GrabbenD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Hardware acceleration through MESA works if Sway is launched with GLES2 api. Are Vulkan and GLES2 relying on different subconponents of MESA in that case (since I'm not using `amdvlk`)?
