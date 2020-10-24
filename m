From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.elementary-calendar: 5.1.0 -> 5.1.1
Date: Sat, 24 Oct 2020 20:37:34 +0000
Message-ID: <101556.c716051974@nixpkgs.nixlore.dev>
In-Reply-To: <101556@nixpkgs.nixlore.dev>
References: <101556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101556#issuecomment-716051974
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like another instance of https://github.com/ryantm/nixpkgs-update/issues/227
```
2020-10-24T14:04:30 [updateScript] 
2020-10-24T14:05:32 [updateScript] Success
2020-10-24T14:05:32 [updateScript] these derivations will be built:
  /nix/store/7xi78dz9xgim5092hz3a7r8p4pwy116a-packages.json.drv
these paths will be fetched (1.79 MiB download, 7.65 MiB unpacked):
  /nix/store/bqgb10pi7yp65hkj1ll1d9iiilkq3zfw-nix-update-0.1
  /nix/store/ks2mhmfyxi0kjn7fq78j9ym9kp6ipnz6-nix-2.3.8-man
  /nix/store/na7767q23fvcl64xmkj7q5hvnn4anmfq-nix-2.3.8
  /nix/store/qw87y1jbmkpmczsg1mnlqcsfcy11yra5-nix-prefetch-0.3.1
copying path '/nix/store/ks2mhmfyxi0kjn7fq78j9ym9kp6ipnz6-nix-2.3.8-man' from 'https://cache.nixos.org'...
copying path '/nix/store/na7767q23fvcl64xmkj7q5hvnn4anmfq-nix-2.3.8' from 'https://cache.nixos.org'...
copying path '/nix/store/qw87y1jbmkpmczsg1mnlqcsfcy11yra5-nix-prefetch-0.3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/bqgb10pi7yp65hkj1ll1d9iiilkq3zfw-nix-update-0.1' from 'https://cache.nixos.org'...
building '/nix/store/7xi78dz9xgim5092hz3a7r8p4pwy116a-packages.json.drv'...
running post-build-hook '/nix/store/52rxckn9v3jfl6zgsnfh6vg21jfqx7np-post-build-hook.sh'...
/nix/store/q1zjp9grl4w92qalkdqjs2bj5d0pf8ih-stdenv-linux/setup: line 796: /tmp/env-vars: Permission denied

Going to be running update for following packages:
 - elementary-calendar-5.1.0

Press Enter key to continue...
Running update for:
 - elementary-calendar-5.1.0: UPDATING ...
 - elementary-calendar-5.1.0: ERROR

--- SHOWING ERROR LOG FOR elementary-calendar-5.1.0 ----------------------

error: Could not determine the runtime directory (i.e. XDG_RUNTIME_DIR).
Traceback (most recent call last):
  File "/nix/store/bqgb10pi7yp65hkj1ll1d9iiilkq3zfw-nix-update-0.1/bin/.nix-update-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/bqgb10pi7yp65hkj1ll1d9iiilkq3zfw-nix-update-0.1/lib/python3.8/site-packages/nix_update/__init__.py", line 142, in main
    package = update(options)
  File "/nix/store/bqgb10pi7yp65hkj1ll1d9iiilkq3zfw-nix-update-0.1/lib/python3.8/site-packages/nix_update/update.py", line 82, in update
    update_src_hash(opts, package.filename, package.hash)
  File "/nix/store/bqgb10pi7yp65hkj1ll1d9iiilkq3zfw-nix-update-0.1/lib/python3.8/site-packages/nix_update/update.py", line 42, in update_src_hash
    target_hash = nix_prefetch([f"(import {opts.import_path} {{}}).{opts.attribute}"])
  File "/nix/store/bqgb10pi7yp65hkj1ll1d9iiilkq3zfw-nix-update-0.1/lib/python3.8/site-packages/nix_update/update.py", line 37, in nix_prefetch
    res = run(["nix-prefetch"] + cmd)
  File "/nix/store/bqgb10pi7yp65hkj1ll1d9iiilkq3zfw-nix-update-0.1/lib/python3.8/site-packages/nix_update/utils.py", line 32, in run
    return subprocess.run(command, cwd=cwd, check=check, text=True, stdout=stdout)
  File "/nix/store/346skv0d24rqnf4npknbp9h5bs14j8zy-python3-3.8.6/lib/python3.8/subprocess.py", line 512, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command '['nix-prefetch', '(import ./. {}).pantheon.elementary-calendar']' returned non-zero exit status 1.


--- SHOWING ERROR LOG FOR elementary-calendar-5.1.0 ----------------------

Packages updated!
```
