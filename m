From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.pytest-dependency:_Fix_build_wi?= =?utf-8?q?th_pytest_=E2=89=A5_6.2.0?=
Date: Sat, 20 Mar 2021 21:17:39 +0000
Message-ID: <117059.c803464578@nixpkgs.nixlore.dev>
In-Reply-To: <117059@nixpkgs.nixlore.dev>
References: <117059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117059#issuecomment-803464578
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117059` at 9716c448 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages built successfully:

- codespell <https://gist.github.com/87e849d8c406f38b41ca465782f6ab39> (python38Packages.codespell)
- python38Packages.entrance <https://gist.github.com/3e1f828717c0359d66f4d0135ad51952>
- python38Packages.entrance-with-router-features <https://gist.github.com/f70426356c5b6a389dde104b7e08b652>
- python38Packages.labgrid <https://gist.github.com/0e2d52efc7f6dcf224d2c9341e030878>
- python38Packages.pytest-dependency <https://gist.github.com/12ca1e549a534e722ba4fc870ff67fc2>
- python38Packages.pytest-order <https://gist.github.com/9ed072fd779689c60b3dec2378b1f7a9>
- python38Packages.sanic <https://gist.github.com/c5977f2d2c4b823933f8109459d2f065>
- python38Packages.sanic-auth <https://gist.github.com/4890fe95a21c8a9c11cd3818653bf4df>
- python39Packages.codespell <https://gist.github.com/b076ac9ed16791e1f177c194cb7d590e>
- python39Packages.entrance <https://gist.github.com/bb960c70166cef8bd30befa0905b4d09>
- python39Packages.entrance-with-router-features <https://gist.github.com/6b273f9eae39dfc27e84e0d89c2887be>
- python39Packages.labgrid <https://gist.github.com/3e974b9848615e46d98ceadf73322db1>
- python39Packages.pytest-dependency <https://gist.github.com/64582435a7d275b2a8710d1902d7012d>
- python39Packages.pytest-order <https://gist.github.com/182094ce439ca77f3058227d89ef900f>
- python39Packages.sanic <https://gist.github.com/bc60dcfc937334192cd9d0cf53d48d85>
- python39Packages.sanic-auth <https://gist.github.com/85ae3855ef66fa346205b2aec18942d4>

  3 suggestions:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-pytest-6.2.2

Near pkgs/development/python-modules/pytest-dependency/default.nix:22:3:
```
   |
22 |   checkInputs = [ pytest ];
   |   ^
```
Near pkgs/development/python-modules/pytest-dependency/default.nix:20:3:
```
   |
20 |   propagatedBuildInputs = [ pytest ];
   |   ^
```
- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-pytest-6.2.2

Near pkgs/development/python-modules/pytest-dependency/default.nix:22:3:
```
   |
22 |   checkInputs = [ pytest ];
   |   ^
```
Near pkgs/development/python-modules/pytest-dependency/default.nix:20:3:
```
   |
20 |   propagatedBuildInputs = [ pytest ];
   |   ^
```
- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/pytest-dependency/default.nix:24:3:
```
   |
24 |   checkPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 117059` at 9716c448 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages built successfully:

- codespell <https://gist.github.com/e36b16ad4468a5d744a2b72f82d23e20> (python38Packages.codespell)
- python38Packages.entrance <https://gist.github.com/271356195877a79c8cc68f5710d15077>
- python38Packages.entrance-with-router-features <https://gist.github.com/aa7a905ea6bbf580dce0d5fc3394adf5>
- python38Packages.labgrid <https://gist.github.com/109e1834f1fc3f0b593c3cc6bceb3670>
- python38Packages.pytest-dependency <https://gist.github.com/ea491a2a602974dc4564c323e152de65>
- python38Packages.pytest-order <https://gist.github.com/ee692576b13e498898e3a72672bf383a>
- python38Packages.sanic <https://gist.github.com/0e890e9f507b24b748dbbd9157012347>
- python38Packages.sanic-auth <https://gist.github.com/ca1df0247b85d35261c70d25b75c6014>
- python39Packages.codespell <https://gist.github.com/2aa4388f838ed5d16aafe6b2b3ae37e3>
- python39Packages.entrance <https://gist.github.com/3e63ebd2b4d8ddba883a02085c96faf3>
- python39Packages.entrance-with-router-features <https://gist.github.com/e8d6a6fe3e6c2bfe9d4552a374268b92>
- python39Packages.labgrid <https://gist.github.com/96060ad452084de735a3a8f98be36414>
- python39Packages.pytest-dependency <https://gist.github.com/a57b996488f181c777ac877407a7be4a>
- python39Packages.pytest-order <https://gist.github.com/f17ba3257ce84bb637ba3f1ba1f53fbb>
- python39Packages.sanic <https://gist.github.com/40ae63a2089060f5c624a561b7f5f37b>
- python39Packages.sanic-auth <https://gist.github.com/2627468cd4a53d154a3ff0c6b0d56839>

  3 suggestions:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-pytest-6.2.2

Near pkgs/development/python-modules/pytest-dependency/default.nix:22:3:
```
   |
22 |   checkInputs = [ pytest ];
   |   ^
```
Near pkgs/development/python-modules/pytest-dependency/default.nix:20:3:
```
   |
20 |   propagatedBuildInputs = [ pytest ];
   |   ^
```
- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-pytest-6.2.2

Near pkgs/development/python-modules/pytest-dependency/default.nix:22:3:
```
   |
22 |   checkInputs = [ pytest ];
   |   ^
```
Near pkgs/development/python-modules/pytest-dependency/default.nix:20:3:
```
   |
20 |   propagatedBuildInputs = [ pytest ];
   |   ^
```
- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/pytest-dependency/default.nix:24:3:
```
   |
24 |   checkPhase = ''
   |   ^
```
