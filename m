From: "kylesferrazza" <kylesferrazza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cerebro: init at 0.11.0
Date: Sun, 25 Aug 2024 17:23:10 +0000
Message-ID: <221238.c2308931488@nixpkgs.nixlore.dev>
In-Reply-To: <221238@nixpkgs.nixlore.dev>
References: <221238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221238#issuecomment-2308931488
X-GitHub-Login: kylesferrazza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could be `nvidia` related... 
```bash
$ ./result/bin/cerebro 

(electron:22952): Gtk-WARNING **: 13:22:27.639: Theme parsing error: gtk.css:9672:21: Not using units is deprecated. Assuming 'px'.
[22952:0825/132227.696167:ERROR:atom_cache.cc(229)] Add _NET_WM_WINDOW_TYPE_SPLASH to kAtomsToCache
DRM kernel driver 'nvidia-drm' in use. NVK requires nouveau.
```
