From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.nvidia_driver: un-break and consider making it default instead of the oh-so-bloated nvidia_x11
Date: Mon, 24 Apr 2023 14:48:25 +0000
Message-ID: <224290.c1520322561@nixpkgs.nixlore.dev>
In-Reply-To: <224290@nixpkgs.nixlore.dev>
References: <224290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224290#issuecomment-1520322561
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into the following notice on the cuda toolkit website:

> For convenience, the NVIDIA driver is installed as part of the CUDA Toolkit installation. Note that this driver is for development purposes and is not recommended for use in production with Tesla GPUs.

Ideally the driver for cuda applications should be https://docs.nvidia.com/datacenter/tesla/index.html which are packaged like the geforce drivers.
