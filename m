From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazarr: 1.0.3 -> 1.1.1
Date: Sun, 04 Sep 2022 21:55:23 +0000
Message-ID: <187158.c1236421962@nixpkgs.nixlore.dev>
In-Reply-To: <187158@nixpkgs.nixlore.dev>
References: <187158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187158#issuecomment-1236421962
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unable to start it
```
Bazarr starting...
Traceback (most recent call last):
  File "/nix/store/hgmlikh171g4za2rc13lmnq8hnp65s2l-bazarr-1.1.1/share/bazarr-1.1.1/bazarr/main.py", line 21, in <module>
    from init import *  # noqa E402
  File "/nix/store/hgmlikh171g4za2rc13lmnq8hnp65s2l-bazarr-1.1.1/share/bazarr-1.1.1/bazarr/init.py", line 26, in <module>
    restore_from_backup()
  File "/nix/store/hgmlikh171g4za2rc13lmnq8hnp65s2l-bazarr-1.1.1/share/bazarr-1.1.1/bazarr/utilities/backup.py", line 89, in restore_from_backup
    restore_config_path = os.path.join(get_restore_path(), 'config.ini')
  File "/nix/store/hgmlikh171g4za2rc13lmnq8hnp65s2l-bazarr-1.1.1/share/bazarr-1.1.1/bazarr/utilities/backup.py", line 28, in get_restore_path
    os.makedirs(restore_dir)
  File "/nix/store/c1vb2z3c64i0sd92iz7fv0lb720qcvhb-python3-3.10.6/lib/python3.10/os.py", line 215, in makedirs
    makedirs(head, exist_ok=exist_ok)
  File "/nix/store/c1vb2z3c64i0sd92iz7fv0lb720qcvhb-python3-3.10.6/lib/python3.10/os.py", line 225, in makedirs
    mkdir(name, mode)
OSError: [Errno 30] Read-only file system: '/nix/store/hgmlikh171g4za2rc13lmnq8hnp65s2l-bazarr-1.1.1/share/bazarr-1.1.1/data'
Bazarr exited.
```
Also it would be good to specify sourceProvenance (or not sure how it is called) in the meta part to note that this is using binary sources
