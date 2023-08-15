From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_matrix-synapse.plugins.matrix-synapse-s3-storag?= =?utf-8?q?e-provider:_add_missin=E2=80=A6?=
Date: Tue, 15 Aug 2023 07:44:25 +0000
Message-ID: <249278.c1678542171@nixpkgs.nixlore.dev>
In-Reply-To: <249278@nixpkgs.nixlore.dev>
References: <249278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249278#issuecomment-1678542171
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another issue:
```bash
error: builder for '/nix/store/wzgkq15lhiqxa0d7gzc0lc8xfh9sbcj0-python3.10-matrix-synapse-s3-storage-provider-1.2.1.drv' failed with exit code 1;
       last 10 log lines:
       >     return _bootstrap._gcd_import(name[level:], package, level)
       >   File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1006, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 688, in _load_unlocked
       >   File "<frozen importlib._bootstrap_external>", line 883, in exec_module
       >   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
       >   File "/nix/store/vbmyzqn83fc01kh2ilbphmxhbypc3wxf-python3.10-matrix-synapse-s3-storage-provider-1.2.1/lib/python3.10/site-packages/s3_storage_provider.py", line 30, in <module>
       >     from synapse.logging.context import LoggingContext, make_deferred_yieldable
       > ModuleNotFoundError: No module named 'synapse'
       For full logs, run 'nix-store -l /nix/store/wzgkq15lhiqxa0d7gzc0lc8xfh9sbcj0-python3.10-matrix-synapse-s3-storage-provider-1.2.1.drv'.
```
