From: "mzabani" <mzabani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_seahub_9.0.10_=E2=86=92_11.0.0?=
Date: Sat, 28 Sep 2024 21:13:50 +0000
Message-ID: <258719.c2380896584@nixpkgs.nixlore.dev>
In-Reply-To: <258719@nixpkgs.nixlore.dev>
References: <258719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258719#issuecomment-2380896584
X-GitHub-Login: mzabani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting an error building seahub on nixos-unstable from today:

```
error: builder for '/nix/store/v0pli8c784ja24qzjwz18x8fkf6bv19w-python3.12-django-compressor-4.5.1.drv' failed with exit code 1;
       last 10 log lines:
       > /build/django_compressor-4.5.1/dist /build/django_compressor-4.5.1
       > Unpacking to: unpacked/django_compressor-4.5.1...OK
       > Repacking wheel as ./django_compressor-4.5.1-py2.py3-none-any.whl...OK
       > /build/django_compressor-4.5.1
       > Finished executing pypaBuildPhase
       > buildPhase completed in 34 seconds
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for django_compressor-4.5.1-py2.py3-none-any.whl
       >   - django>=4.2 not satisfied by version 3.2.25
       For full logs, run 'nix log /nix/store/v0pli8c784ja24qzjwz18x8fkf6bv19w-python3.12-django-compressor-4.5.1.drv'.
error: 1 dependencies of derivation '/nix/store/fjc7kqmgx8kln903r9vpr18jzid6vq2c-seahub-10.0.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xr6hs6bvmgavjrq681lcfnhxbp6a571q-unit-seahub.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q7bnjcry95wxahi8wgya2v696p3yn5x1-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/izywdiz9fdqrsn7zywwfdjaxqmi6hadb-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k59ckcz9wqn4l3ak2cwjs2h06q7h2gjv-nixos-system-raspberrypi-24.11.20240926.1925c60.drv' failed to build
```

Is anyone else running into this? I don't know if I'm doing something wrong so it'd be good to confirm. And it might be good to check if seafile 11 helps avoid this issue..
