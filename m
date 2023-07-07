From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-07-06
Date: Fri, 07 Jul 2023 17:32:54 +0000
Message-ID: <241951.c1625726447@nixpkgs.nixlore.dev>
In-Reply-To: <241951@nixpkgs.nixlore.dev>
References: <241951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241951#issuecomment-1625726447
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `gcc` variants fail to build on x86_64-darwin, repeatedly (including gfortran) and reproduced locally.
  https://hydra.nixos.org/build/226712722

  ```
  *** This configuration is not supported in the following subdirectories:
       target-libsanitizer target-libvtv target-libphobos target-libffi target-libgo gnattools gotools target-libada target-libbacktrace target-libgfortran target-liboffloadmic
      (Any other directories should still work fine.)
  ```
  https://github.com/NixOS/nixpkgs/pull/242108
