From: "PlumpMath" <PlumpMath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python module tensorflow-bin
Date: Mon, 03 Oct 2022 12:29:34 +0000
Message-ID: <194217.c1265370171@nixpkgs.nixlore.dev>
In-Reply-To: <194217@nixpkgs.nixlore.dev>
References: <194217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194217#issuecomment-1265370171
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

$ nix log /nix/store/nvcrjrjlamyhkadqa8f35kgrz1932gxw-python3.10-tensorflow-2.9.1.drv
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing wheel setup hook
Using wheelUnpackPhase
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
Executing wheelUnpackPhase
Finished executing wheelUnpackPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
/tmp/nix-build-python3.10-tensorflow-2.9.1.drv-0/dist /tmp/nix-build-python3.10-tensorflow-2.9.1.drv-0
Unpacking to: unpacked/tensorflow_cpu-2.9.1...OK
Repacking wheel as ./tensorflow_cpu-2.9.1-cp310-cp310-manylinux2014_x86_64.manylinux_2_17_x86_64.whl...OK
/tmp/nix-build-python3.10-tensorflow-2.9.1.drv-0
no configure script, doing nothing
configurePhase completed in 1 minutes 15 seconds
@nix { "action": "setPhase", "phase": "buildPhase" }
building
no Makefile, doing nothing
@nix { "action": "setPhase", "phase": "installPhase" }
installing
Executing pipInstallPhase
/tmp/nix-build-python3.10-tensorflow-2.9.1.drv-0/dist /tmp/nix-build-python3.10-tensorflow-2.9.1.drv-0
Processing ./tensorflow_cpu-2.9.1-cp310-cp310-manylinux_2_17_x86_64.manylinux2014_x86_64.whl
Requirement already satisfied: six>=1.12.0 in /nix/store/qb8l07yw65mhmnvffvcn3sj0dnp7jww1-python3.10-six-1.16.0/lib/python3.10/site-packages (from tensorflo>
Requirement already satisfied: termcolor>=1.1.0 in /nix/store/q685b9rgwpscrg4gdkc3j6wygsl9c1bd-python3.10-termcolor-2.0.1/lib/python3.10/site-packages (from>
Requirement already satisfied: numpy>=1.20 in /nix/store/im3vjpskp1ismclgasz8466klyjiz0sr-python3.10-numpy-1.23.3/lib/python3.10/site-packages (from tensorf>
Requirement already satisfied: grpcio<2.0,>=1.24.3 in /nix/store/kd0sy48r02vgpbmqd9nj0gn3765i0g0z-python3.10-grpcio-1.48.1/lib/python3.10/site-packages (fro>
Requirement already satisfied: setuptools in /nix/store/3jb3dgp57429y07my17hnhbd5q9f1rm8-python3.10-setuptools-65.3.0/lib/python3.10/site-packages (from ten>
Requirement already satisfied: typing-extensions>=3.6.6 in /nix/store/cyw1g8k4cx9sbhcriyrmn1cjpp3qk7wv-python3.10-typing-extensions-4.3.0/lib/python3.10/sit>
ERROR: Could not find a version that satisfies the requirement tensorboard<2.10,>=2.9 (from tensorflow-cpu) (from versions: none)
ERROR: No matching distribution found for tensorboard<2.10,>=2.9
