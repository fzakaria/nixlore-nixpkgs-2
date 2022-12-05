From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazarr: 1.1.2 -> 1.1.3
Date: Mon, 05 Dec 2022 17:23:13 +0000
Message-ID: <204634.r1204958670@nixpkgs.nixlore.dev>
In-Reply-To: <204634@nixpkgs.nixlore.dev>
References: <204634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204634#pullrequestreview-1204958670
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can not be tested with nix-review.
```
[nix-shell:~/.cache/nixpkgs-review/pr-204634-1]$ bazarr 
Bazarr starting...
Traceback (most recent call last):
  File "/nix/store/ychpqvm4hhv74jdflf7ah71pcdhc4dv6-bazarr-1.1.3/share/bazarr/bazarr/main.py", line 22, in <module>
    from init import *  # noqa E402
  File "/nix/store/ychpqvm4hhv74jdflf7ah71pcdhc4dv6-bazarr-1.1.3/share/bazarr/bazarr/init.py", line 26, in <module>
    restore_from_backup()
  File "/nix/store/ychpqvm4hhv74jdflf7ah71pcdhc4dv6-bazarr-1.1.3/share/bazarr/bazarr/utilities/backup.py", line 89, in restore_from_backup
    restore_config_path = os.path.join(get_restore_path(), 'config.ini')
  File "/nix/store/ychpqvm4hhv74jdflf7ah71pcdhc4dv6-bazarr-1.1.3/share/bazarr/bazarr/utilities/backup.py", line 28, in get_restore_path
    os.makedirs(restore_dir)
  File "/nix/store/zdba9frlxj2ba8ca095win3nphsiiqhb-python3-3.10.8/lib/python3.10/os.py", line 215, in makedirs
    makedirs(head, exist_ok=exist_ok)
  File "/nix/store/zdba9frlxj2ba8ca095win3nphsiiqhb-python3-3.10.8/lib/python3.10/os.py", line 225, in makedirs
    mkdir(name, mode)
OSError: [Errno 30] Read-only file system: '/nix/store/ychpqvm4hhv74jdflf7ah71pcdhc4dv6-bazarr-1.1.3/share/bazarr/data'
Bazarr exited.
```
