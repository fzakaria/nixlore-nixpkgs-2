From: "umeat" <umeat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AWS CLI 2 not building from unstable
Date: Thu, 26 Nov 2020 07:44:34 +0000
Message-ID: <104991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104991
X-GitHub-Login: umeat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Can't install awscli2 from unstable.

**To Reproduce**
Steps to reproduce the behavior:
1. nix-env -iA nixos.awscli2

**Expected behavior**
awscli2 is installed.

**Screenshots**
I get this:
```
...
adding 'awscli-2.0.54.data/scripts/aws_zsh_completer.sh'
adding 'awscli-2.0.54.dist-info/LICENSE.txt'
adding 'awscli-2.0.54.dist-info/METADATA'
adding 'awscli-2.0.54.dist-info/WHEEL'
adding 'awscli-2.0.54.dist-info/top_level.txt'
adding 'awscli-2.0.54.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/tmp/nix-build-awscli2-2.0.54.drv-0/source/dist /tmp/nix-build-awscli2-2.0.54.drv-0/source
DEPRECATION: The -b/--build/--build-dir/--build-directory option is deprecated. pip 20.3 will remove support for this functionality. A possible replacement is use the TMPDIR/TEMP/TMP environment variable, possibly combined with --no-clean. You can find discussion regarding this at https://github.com/pypa/pip/issues/8333.
Processing ./awscli-2.0.54-py2.py3-none-any.whl
ERROR: Could not find a version that satisfies the requirement colorama<0.4.4,>=0.2.5 (from awscli==2.0.54) (from versions: none)
ERROR: No matching distribution found for colorama<0.4.4,>=0.2.5 (from awscli==2.0.54)
builder for '/nix/store/zl21rmh2nramj1wwxab1qj31rjmmh5y8-awscli2-2.0.54.drv' failed with exit code 1
error: build of '/nix/store/zl21rmh2nramj1wwxab1qj31rjmmh5y8-awscli2-2.0.54.drv' failed

```
**Notify maintainers**

@bhipple @davegallant

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/fp7y3g7nwsy3hp0xlgmbh2rigz1ksjss-bash-interactive-4.4-p23-dev
copying path '/nix/store/fp7y3g7nwsy3hp0xlgmbh2rigz1ksjss-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.77, NixOS, 21.03pre253635.2247d824fe0 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-21.03pre253635.2247d824fe0"`
 - channels(brandon): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104991
