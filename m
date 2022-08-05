From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudatoolkit_11_7: init at 11.7.0
Date: Fri, 05 Aug 2022 22:18:22 +0000
Message-ID: <179912.c1207020841@nixpkgs.nixlore.dev>
In-Reply-To: <179912@nixpkgs.nixlore.dev>
References: <179912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179912#issuecomment-1207020841
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 11.7.0 would need to be added [here](https://github.com/NixOS/nixpkgs/blob/4949fcec588f55b40d03335c583201637c1b87de/pkgs/development/libraries/science/math/tensorrt/extension.nix#L60), assuming it's compatible. (cc @aidalgol)

@samuela
That version is not.  The list of supported versions in that file is exactly as listed on the nvidia download page.  There is a newer version of TensorRT that supports CUDA 11.7, but it requires cuDNN 8.4, which is not yet in nixpkgs.
