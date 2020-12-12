From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.clldutils: 3.5.4 -> 3.6.0
Date: Sat, 12 Dec 2020 16:55:11 +0000
Message-ID: <106757.c743783467@nixpkgs.nixlore.dev>
In-Reply-To: <106757@nixpkgs.nixlore.dev>
References: <106757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106757#issuecomment-743783467
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue is unrelated to this change. `tts` does not build due to dependency failure in tensorflow.
```
/build/tensorflow-2.3.1-python/dist /build/tensorflow-2.3.1-python
Processing ./tensorflow-2.3.1-cp38-cp38-linux_x86_64.whl
Requirement already satisfied: absl-py>=0.7.0 in /nix/store/fq0f8jnsf5jal8l2lhc9j4k6x81ahdg1-python3.8-absl-py-0.11.0/lib/python3.8/site-packages (from tensorflow==2.3.1) (0.11.0)
ERROR: Could not find a version that satisfies the requirement h5py<2.11.0,>=2.10.0 (from tensorflow)
ERROR: No matching distribution found for h5py<2.11.0,>=2.10.0
builder for '/nix/store/vmhxascfyjfxj7rwp7bn5pn0czi1z18r-python3.8-tensorflow-2.3.1.drv' failed with exit code 1
```
Addressed in https://github.com/NixOS/nixpkgs/pull/106769.
