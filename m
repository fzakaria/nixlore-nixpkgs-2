From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_12_2.cudatoolkit: init at 12.2.0
Date: Fri, 30 Jun 2023 14:29:27 +0000
Message-ID: <240457.c1614738474@nixpkgs.nixlore.dev>
In-Reply-To: <240457@nixpkgs.nixlore.dev>
References: <240457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240457#issuecomment-1614738474
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] Seems to build:
    ```
    ❯ NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:Dessix/nixpkgs/dev/dessix/update-cudatoolkit-12.2#cudaPackages_12_2.cuda_nvcc
    ❯
    ```
- [x] JSON matches what I download manually
- [ ] Commit message: previous commits seem to have followed the pattern, `cudaPackages_12: init at 12.0.0`, `cudaPackages_12_1: init at 12.1.1; cudnn: don't break cudaPackages`, etc
