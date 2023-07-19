From: "ogoid" <ogoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages.cudnn: fixes libcublas not found error #236070
Date: Wed, 19 Jul 2023 19:29:29 +0000
Message-ID: <243729.c1642642117@nixpkgs.nixlore.dev>
In-Reply-To: <243729@nixpkgs.nixlore.dev>
References: <243729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243729#issuecomment-1642642117
X-GitHub-Login: ogoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason just patching libcudnn_ops_infer.so is enough for me, but I added the suggested modification.

I also see a `libcublas` parameter in https://github.com/NixOS/nixpkgs/blob/aadb3f3058f8a93c5cc2b5de843d700d106218c1/pkgs/development/libraries/science/math/cudnn/generic.nix#L9.

Should we check if cublas is available somehow? What would be the proper way?
