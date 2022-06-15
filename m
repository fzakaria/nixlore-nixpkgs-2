From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytorch: add pybind11 to buildInputs
Date: Wed, 15 Jun 2022 22:26:23 +0000
Message-ID: <175962.c1157011755@nixpkgs.nixlore.dev>
In-Reply-To: <175962@nixpkgs.nixlore.dev>
References: <175962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175962#issuecomment-1157011755
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, those seem to be caused by
```
error: hash mismatch in fixed-output derivation '/nix/store/m604ai7h3qn0f973drm3bjkpl0d1122k-source.drv':
         specified: sha256-NJxklOpIbSbi/SB/rafBNllpnNb1yWLVpyB2f/U0i78=
            got:    sha256-vIDyqYj9HuH5gVcc6KPkB2NNTAggiPHyAR2fCXOQzsE=
error: 1 dependencies of derivation '/nix/store/whd26jmzyy9pp21pf2ar0zm89v068f9g-python3.10-aesara-2.7.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ix2a43rb86bqpmmy3wvx2kf12lgj72fx-python3.9-aesara-2.7.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/h0cmjf5ai4xjicw65injlf9aa62zibpz-python3.10-aeppl-0.0.31.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7n45ig3jsyh57l09zdrd2y4scigh80p6-python3.9-aeppl-0.0.31.drv' failed to build
error: 2 dependencies of derivation '/nix/store/241ym0x696c5djb6g32j5w3ss2d0i369-python3.10-pymc-4.0.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/mghlxad1xcwli8jjpk16i5al351r39gl-python3.9-pymc-4.0.0.drv' failed to build
```
