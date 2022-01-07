From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opencl regression: `OCL_ICD_VENDORS` not setup anymore?
Date: Fri, 07 Jan 2022 16:44:31 +0000
Message-ID: <153865.c1007557980@nixpkgs.nixlore.dev>
In-Reply-To: <153865@nixpkgs.nixlore.dev>
References: <153865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153865#issuecomment-1007557980
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't say I know OpenCL stuff.  Maybe it would help to make the NixOS module create a symlink from `/etc/OpenCL` to `/run/opengl-driver/etc/OpenCL` ?
