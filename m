From: "PlumpMath" <PlumpMath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python module tensorflow-bin
Date: Mon, 03 Oct 2022 12:28:59 +0000
Message-ID: <194217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194217
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

error: builder for '/nix/store/nvcrjrjlamyhkadqa8f35kgrz1932gxw-python3.10-tensorflow-2.9.1.drv' failed with exit code 1;
       last 10 log lines:
       > Processing ./tensorflow_cpu-2.9.1-cp310-cp310-manylinux_2_17_x86_64.manylinux2014_x86_64.whl
       > Requirement already satisfied: six>=1.12.0 in /nix/store/qb8l07yw65mhmnvffvcn3sj0dnp7jww1-python3.10-six-1.16.0/lib/python3.10/site-packages (from tensorflow-cpu==2.9.1) (1.16.0)
       > Requirement already satisfied: termcolor>=1.1.0 in /nix/store/q685b9rgwpscrg4gdkc3j6wygsl9c1bd-python3.10-termcolor-2.0.1/lib/python3.10/site-packages (from tensorflow-cpu==2.9.1) (2.0.1)
       > Requirement already satisfied: numpy>=1.20 in /nix/store/im3vjpskp1ismclgasz8466klyjiz0sr-python3.10-numpy-1.23.3/lib/python3.10/site-packages (from tensorflow-cpu==2.9.1) (1.23.3)
       > Requirement already satisfied: grpcio<2.0,>=1.24.3 in /nix/store/kd0sy48r02vgpbmqd9nj0gn3765i0g0z-python3.10-grpcio-1.48.1/lib/python3.10/site-packages (from tensorflow-cpu==2.9.1) (1.48.1)
       > Requirement already satisfied: setuptools in /nix/store/3jb3dgp57429y07my17hnhbd5q9f1rm8-python3.10-setuptools-65.3.0/lib/python3.10/site-packages (from tensorflow-cpu==2.9.1) (65.3.0.post0)
       > Requirement already satisfied: typing-extensions>=3.6.6 in /nix/store/cyw1g8k4cx9sbhcriyrmn1cjpp3qk7wv-python3.10-typing-extensions-4.3.0/lib/python3.10/site-packages (from tensorflow-cpu==2.9.1) (4.3.0)
       > ERROR: Could not find a version that satisfies the requirement tensorboard<2.10,>=2.9 (from tensorflow-cpu) (from versions: none)
       > ERROR: No matching distribution found for tensorboard<2.10,>=2.9
       >
       For full logs, run 'nix log /nix/store/nvcrjrjlamyhkadqa8f35kgrz1932gxw-python3.10-tensorflow-2.9.1.drv'.
error: 1 dependencies of derivation '/nix/store/6nplv3x96ss068x75yw5k0ypypm3rfck-python3-3.10.7-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hcr62717yy3rbyqqiwznrlpxypbijivx-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jvcb0wmmydsp2axw2snmwp0v9m3hqnv4-nixos-system-gram-22.11.20221003.5f53dac.drv' failed to build

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194217
