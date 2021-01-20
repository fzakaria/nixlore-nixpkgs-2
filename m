From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python on Darwin: pyobj tracking issue
Date: Wed, 20 Jan 2021 23:41:15 +0000
Message-ID: <105156.c764030971@nixpkgs.nixlore.dev>
In-Reply-To: <105156@nixpkgs.nixlore.dev>
References: <105156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105156#issuecomment-764030971
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also affects `ntfy`:

```
installing
Executing pipInstallPhase
/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-ntfy-2.7.0.drv-0/source/dist /private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-ntfy-2.7.0.drv-0/source
Processing ./ntfy-2.7.0-py2.py3-none-any.whl
Requirement already satisfied: requests in /nix/store/z3nyksz6f7yqznwkdmzd8fzd2fa8xi2n-python3.8-requests-2.25.0/lib/python3.8/site-packages (from ntfy==2.7.0) (2.25.0)
ERROR: Could not find a version that satisfies the requirement pyobjc; sys_platform == "darwin" (from ntfy)
ERROR: No matching distribution found for pyobjc; sys_platform == "darwin"
builder for '/nix/store/jim8hzs0js0d8y6l0d9g7iqsr35dgbd6-ntfy-2.7.0.drv' failed with exit code 1
error: build of '/nix/store/jim8hzs0js0d8y6l0d9g7iqsr35dgbd6-ntfy-2.7.0.drv' failed
```
