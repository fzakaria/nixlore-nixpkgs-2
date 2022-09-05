From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ~/.conda/etc/profile.d/conda.sh: No such file or directory when running
Date: Mon, 05 Sep 2022 11:19:43 +0000
Message-ID: <189839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189839
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I was following the instructions at https://xeiaso.net/blog/stable-diffusion-nixos to run stable-diffusion and when running 
```
nix shell nixpkgs#conda
conda-shell
```
 I got
```
/home/teto/.conda/etc/profile.d/conda.sh: No such file or directory
```
which I found surprising (especially as it's the first progran that I run that get into a FHS). 

### Expected behavior
I am not sure what I would expect, maybe recommand to run `conda-install` if the folder ~/.conda doesnt exist ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189839
