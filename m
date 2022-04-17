From: "ifurther" <ifurther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pipenv: No module named 'jnius'
Date: Sun, 17 Apr 2022 16:26:39 +0000
Message-ID: <169073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169073
X-GitHub-Login: ifurther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`Traceback (most recent call last):
  File "/nix/store/z4sd700l05shq1z72g21w0fav2xs955d-pipenv-2022.1.8/lib/python3.9/site-packages/pipenv/vendor/platformdirs/android.py", line 83, in _android_folder
    from jnius import autoclass  # noqa: SC200
ModuleNotFoundError: No module named 'jnius'`

### Expected behavior
The error is belong in pipenv using jnius on Android.

### Notify maintainers

### Metadata
 - system: `"aarch64-linux"`
 - host os: `Linux 3.10.84-perf-g39a29a8`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.16`
 - channels(nix-on-droid): `"home-manager-21.11, nix-on-droid-21.11, nixpkgs-21.11.337090.0a862f558d4"`
 - nixpkgs: `/data/data/com.termux.nix/files/home/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169073
