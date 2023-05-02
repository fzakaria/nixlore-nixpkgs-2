From: "pfmephisto" <pfmephisto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Open3D
Date: Tue, 02 May 2023 09:38:38 +0000
Message-ID: <115218.c1531174500@nixpkgs.nixlore.dev>
In-Reply-To: <115218@nixpkgs.nixlore.dev>
References: <115218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115218#issuecomment-1531174500
X-GitHub-Login: pfmephisto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rowanG077 Thanks,

yah that brings me down to `libglapi.so.0` `libdrm.so.2` `libexpat.so.1` `libXfixes.so.3` and `libXxf86vm.so.1` missing.

Those in turn seem to be dependencies of `kms_swrast_dri.so` `libEGL.so.1` `libgallium_dri.so` `libGL.so.1` and `swrast_dri.so`

Could it be that there are some libGL libraries that also simply just need to be remapped?

Is there a way to explore what is inside a package e.g. start a nix-shell and then explore the directories it adds?
Then I could try to have a look and see what I find.
