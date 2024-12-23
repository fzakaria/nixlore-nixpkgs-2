From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] ROCm packages
Date: Mon, 23 Dec 2024 15:59:00 +0000
Message-ID: <197885.c2559948523@nixpkgs.nixlore.dev>
In-Reply-To: <197885@nixpkgs.nixlore.dev>
References: <197885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197885#issuecomment-2559948523
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, maintainer of the ROCm stack for Solus here and author of #298388 and #305920. I just finished updating the entire Solus ROCm stack to v6.2.4 (we're generally one minor version behind to wait for PyTorch to catch up) and I'm also in the process of trying to update ROCm in nixpkgs to v6.3. Feel free to reference [our package recipes](https://github.com/GZGavinZhao/packages/tree/rocm624) for the patches, compiler flags, and environment variables we used. Just search for the package name in the search bar and you should find the recipe in a `package.yml` file. I'm also happy to help with building `composable_kernel` because I had a ton of (admittedly unpleasant) experience trying to compile it :sweat_smile:
