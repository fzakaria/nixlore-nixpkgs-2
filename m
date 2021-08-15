From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geekbench5 --compute opencl fails
Date: Sun, 15 Aug 2021 01:42:40 +0000
Message-ID: <94982.c898981719@nixpkgs.nixlore.dev>
In-Reply-To: <94982@nixpkgs.nixlore.dev>
References: <94982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94982#issuecomment-898981719
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When i install these drivers i don't get the error anymore.

`hardware.opengl.extraPackages = with pkgs; [ amdvlk intel-ocl rocm-opencl-icd ];`

With better software i get a way better score.

![Screenshot from 2021-08-15 03-39-57](https://user-images.githubusercontent.com/91113/129464282-46ce8e5e-c263-4c83-819c-35e4ca8a07fa.png)

Same hardware!
