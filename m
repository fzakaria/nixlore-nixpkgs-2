From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonraker: unstable-2022-03-10 -> unstable-2022-03-25
Date: Sat, 30 Apr 2022 04:18:36 +0000
Message-ID: <165896.c1113912001@nixpkgs.nixlore.dev>
In-Reply-To: <165896@nixpkgs.nixlore.dev>
References: <165896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165896#issuecomment-1113912001
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
error: builder for '/nix/store/pk0inw9lbkq8cymc7rg5l7d42gcfkxkr-python3.9-preprocess-cancellation-0.2.0.drv' failed with exit code 1;
       last 10 log lines:
       >   full command: /nix/store/hym1n0ygqp9wcm7pxn4sfrql3fg7xa09-python3-3.9.12/bin/python3.9 /nix/store/sp288mm6y6i8nakr5drk725981cmlggm-python3.9-pip-22.0.4/lib/python3.9/site-packages/pip/_vendor/pep517/in_process/_in_process.py prepare_metadata_for_build_wheel /build/tmpm_evyiwb
       >   cwd: /build/source
       >   Preparing metadata (pyproject.toml) ... error
       > error: metadata-generation-failed
       >
       > × Encountered error while generating package metadata.
       > ╰─> See above for output.
       >
       > note: This is an issue with the package mentioned above, not pip.
       > hint: See above for details.
       For full logs, run 'nix log /nix/store/pk0inw9lbkq8cymc7rg5l7d42gcfkxkr-python3.9-preprocess-cancellation-0.2.0.drv'.
error: 1 dependencies of derivation '/nix/store/c40z5xwk6a1x0mimpai1j3yr0fm4q4s9-python3-3.9.12-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hbzfkj2pwf1jmk8j1wmp62m8isxlkkkr-moonraker-unstable-2022-03-25.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pynzyh5l01bmcvwc3xn1qnp473i3zwf1-review-shell.drv' failed to build
```
