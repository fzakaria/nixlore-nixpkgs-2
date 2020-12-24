From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.{backports_unittest-mock,pytest-black,pytest-mypy,setuptools-scm-git-archive}: Disable tests
Date: Thu, 24 Dec 2020 23:54:06 +0000
Message-ID: <107492.c751131856@nixpkgs.nixlore.dev>
In-Reply-To: <107492@nixpkgs.nixlore.dev>
References: <107492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107492#issuecomment-751131856
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107492` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- bareos
- pepper

  4 packages failed to build:

- python39Packages.WSME
- python39Packages.img2pdf
- python39Packages.pikepdf
- sambaFull (samba4Full)

  91 packages built:

- ceph (ceph-dev)
- ceph-client
- errbot
- fava
- flexget
- img2pdf (python38Packages.img2pdf)
- libceph
- mnemosyne
- ocrmypdf
- paperless
- paperwork
- pdfarranger
- python37Packages.WSME
- python37Packages.backports_functools_lru_cache
- python37Packages.backports_unittest-mock
- python37Packages.cheroot
- python37Packages.cherrypy
- python37Packages.ics
- python37Packages.img2pdf
- python37Packages.irc
- python37Packages.jaraco_collections
- python37Packages.jaraco_functools
- python37Packages.jaraco_logging
- python37Packages.jaraco_text
- python37Packages.paperwork-backend
- python37Packages.paperwork-shell
- python37Packages.pikepdf
- python37Packages.portend
- python37Packages.pyalgotrade
- python37Packages.pyocr
- python37Packages.pytest-black
- python37Packages.pytest-mypy
- python37Packages.setuptools-scm-git-archive
- python37Packages.sseclient
- python37Packages.tatsu
- python37Packages.tempora
- python37Packages.vispy
- python37Packages.ws4py
- python37Packages.zerobin
- python38Packages.WSME
- python38Packages.backports_functools_lru_cache
- python38Packages.backports_unittest-mock
- python38Packages.cheroot
- python38Packages.cherrypy
- python38Packages.ics
- python38Packages.irc
- python38Packages.jaraco_collections
- python38Packages.jaraco_functools
- python38Packages.jaraco_logging
- python38Packages.jaraco_text
- python38Packages.paperwork-backend
- python38Packages.paperwork-shell
- python38Packages.pikepdf
- python38Packages.portend
- python38Packages.pyalgotrade
- python38Packages.pyocr
- python38Packages.pytest-black
- python38Packages.pytest-mypy
- python38Packages.setuptools-scm-git-archive
- python38Packages.sseclient
- python38Packages.tatsu
- python38Packages.tempora
- python38Packages.vispy
- python38Packages.ws4py
- python38Packages.zerobin
- python39Packages.backports_functools_lru_cache
- python39Packages.backports_unittest-mock
- python39Packages.cheroot
- python39Packages.cherrypy
- python39Packages.ics
- python39Packages.irc
- python39Packages.jaraco_collections
- python39Packages.jaraco_functools
- python39Packages.jaraco_logging
- python39Packages.jaraco_text
- python39Packages.paperwork-backend
- python39Packages.paperwork-shell
- python39Packages.portend
- python39Packages.pyalgotrade
- python39Packages.pyocr
- python39Packages.pytest-black
- python39Packages.pytest-mypy
- python39Packages.setuptools-scm-git-archive
- python39Packages.sseclient
- python39Packages.tatsu
- python39Packages.tempora
- python39Packages.vispy
- python39Packages.ws4py
- python39Packages.zerobin
- sabnzbd
- tribler

samba
```
In file included from ../../source3/modules/vfs_glusterfs.c:41:
/nix/store/8phyqn14h39r6icqn70w54p3gvcx5rz0-glusterfs-8.3/include/glusterfs/api/glfs.h:717:1: note: declared here
  717 | glfs_pwrite(glfs_fd_t *fd, const void *buf, size_t count, off_t offset,
      | ^~~~~~~~~~~
../../source3/modules/vfs_glusterfs.c: In function ‘vfs_gluster_pwrite’:
../../source3/modules/vfs_glusterfs.c:1119:8: error: too few arguments to function ‘glfs_pwrite’
 1119 |  ret = glfs_pwrite(glfd, data, n, offset, 0);
      |        ^~~~~~~~~~~
In file included from ../../source3/modules/vfs_glusterfs.c:41:
/nix/store/8phyqn14h39r6icqn70w54p3gvcx5rz0-glusterfs-8.3/include/glusterfs/api/glfs.h:717:1: note: declared here
  717 | glfs_pwrite(glfs_fd_t *fd, const void *buf, size_t count, off_t offset,
      | ^~~~~~~~~~~
../../source3/modules/vfs_glusterfs.c: In function ‘vfs_gluster_fsync_do’:
../../source3/modules/vfs_glusterfs.c:1245:16: error: too few arguments to function ‘glfs_fsync’
 1245 |   state->ret = glfs_fsync(state->fd);
      |                ^~~~~~~~~~
In file included from ../../source3/modules/vfs_glusterfs.c:41:
/nix/store/8phyqn14h39r6icqn70w54p3gvcx5rz0-glusterfs-8.3/include/glusterfs/api/glfs.h:790:1: note: declared here
  790 | glfs_fsync(glfs_fd_t *fd, struct glfs_stat *prestat,
      | ^~~~~~~~~~
../../source3/modules/vfs_glusterfs.c: In function ‘vfs_gluster_ftruncate’:
../../source3/modules/vfs_glusterfs.c:1579:8: error: too few arguments to function ‘glfs_ftruncate’
 1579 |  ret = glfs_ftruncate(glfd, offset);
      |        ^~~~~~~~~~~~~~
In file included from ../../source3/modules/vfs_glusterfs.c:41:
/nix/store/8phyqn14h39r6icqn70w54p3gvcx5rz0-glusterfs-8.3/include/glusterfs/api/glfs.h:768:1: note: declared here
  768 | glfs_ftruncate(glfs_fd_t *fd, off_t length, struct glfs_stat *prestat,
      | ^~~~~~~~~~~~~~

Waf: Leaving directory `/build/samba-4.13.3/bin/default'
Build failed
 -> task in 'vfs_glusterfs.objlist' failed with exit status 1 (run with -v to display more information)
make: *** [Makefile:7: all] Error 1
```
Probably timed out.
