From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Cimg lockstep
Date: Sat, 29 Apr 2023 22:51:55 +0000
Message-ID: <228986.r1407032958@nixpkgs.nixlore.dev>
In-Reply-To: <228986@nixpkgs.nixlore.dev>
References: <228986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228986#pullrequestreview-1407032958
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These changes mostly look fine enough to me and brief testing indicates everything is working, thank you!

I left one question since this does make it so that `gmic.gmic_stdlib` is no longer a thing

---

Result of `nixpkgs-review pr 228986` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build (also failing in Hydra):

- openroad (Hydra failure <https://hydra.nixos.org/build/217586470>)

  26 packages built:

- ceph (ceph-dev)
- ceph-client
- ceph-csi
- ceph.dev (ceph-dev.dev)
- ceph.doc (ceph-dev.doc)
- libceph (ceph.lib ,libceph.dev ,libceph.doc ,libceph.lib ,libceph.man)
- ceph.man (ceph-dev.man)
- cimg
- cimg.doc
- darktable
- gimp-with-plugins
- gimpPlugins.gmic
- gmic
- gmic-qt
- gmic.dev
- gmic.lib
- gmic.man
- imgcat
- phash
- photoprism
- qemu_full
- qemu_full.debug
- qemu_full.ga
- sambaFull (samba4Full)
- sambaFull.dev (samba4Full.dev)
- sambaFull.man (samba4Full.man)
