From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python: don't use keep for hooks, so they will be spliced
Date: Wed, 26 Jul 2023 20:16:50 +0000
Message-ID: <228139.c1652433309@nixpkgs.nixlore.dev>
In-Reply-To: <228139@nixpkgs.nixlore.dev>
References: <228139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228139#issuecomment-1652433309
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PyQt5 failure
<pre>
error: builder for '/nix/store/w8a7pipahqqj1mg30kdvh33ilr88m7bk-python3.10-PyQt5-5.15.9-aarch64-unknown-linux-gnu.drv' failed with exit code 1;
       last 10 log lines:
       >   full command: /nix/store/ci5b14j87px5h2j83244qrdxzy9c89lc-python3-3.10.12/bin/python3.10 /nix/store/04r3170l9d81id0gd4nk1cr14jjbfa3p-python3.10-pip-23.0.1/lib/python3.10/site-packages/pip/_vendor/pyproject_hooks/_in_process/_in_process.py prepare_metadata_for_build_wheel /build/tmpxoo9ltc7
       >   cwd: /build/PyQt5-5.15.9
       >   Preparing metadata (pyproject.toml) ... error
       > error: metadata-generation-failed
       >
       > × Encountered error while generating package metadata.
       > ╰─> See above for output.
       >
       > note: This is an issue with the package mentioned above, not pip.
       > hint: See above for details.
       For full logs, run 'nix log /nix/store/w8a7pipahqqj1mg30kdvh33ilr88m7bk-python3.10-PyQt5-5.15.9-aarch64-unknown-linux-gnu.drv'.

</pre>
