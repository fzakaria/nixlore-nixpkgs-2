From: "vigilancetech-com" <vigilancetech-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sauerbraten not saving settings
Date: Tue, 20 Jul 2021 04:12:48 +0000
Message-ID: <129364.c883037088@nixpkgs.nixlore.dev>
In-Reply-To: <129364@nixpkgs.nixlore.dev>
References: <129364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129364#issuecomment-883037088
X-GitHub-Login: vigilancetech-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I upgraded, some errors flashed by during the upgrade that I can't find the log for.   When I rebooted really quickly a UEFI error flashed by which was too quick to read, now when I try to execute sauerbraten_client I get:

`init: sdl
libGL error: MESA-LOADER: failed to open radeonsi: /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6: version `GLIBC_2.32' not found (required by /run/opengl-driver/lib/dri/radeonsi_dri.so) (search paths /run/opengl-driver/lib/dri)
libGL error: failed to load driver: radeonsi
libGL error: MESA-LOADER: failed to open radeonsi: /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6: version `GLIBC_2.32' not found (required by /run/opengl-driver/lib/dri/radeonsi_dri.so) (search paths /run/opengl-driver/lib/dri)
libGL error: failed to load driver: radeonsi
libGL error: MESA-LOADER: failed to open swrast: /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6: version `GLIBC_2.32' not found (required by /run/opengl-driver/lib/dri/swrast_dri.so) (search paths /run/opengl-driver/lib/dri)
libGL error: failed to load driver: swrast
X Error of failed request:  BadValue (integer parameter out of range for operation)
  Major opcode of failed request:  152 (GLX)
  Minor opcode of failed request:  3 (X_GLXCreateContext)
  Value in failed request:  0x0
  Serial number of failed request:  107
  Current serial number in output stream:  108
`

Also, coincidentally, when I try and bring up emacs 28 I get this:

`/nix/store/ysaiynbnr9vp1l83pq9fdlzydzybdcar-glib-networking-2.68.1/lib/gio/modules/libgiognutls.so: undefined symbol: g_tls_channel_binding_error_quark
Failed to load module: /nix/store/ysaiynbnr9vp1l83pq9fdlzydzybdcar-glib-networking-2.68.1/lib/gio/modules/libgiognutls.so
`

Which may be related to this?

[https://githubmemory.com/repo/vlaci/openconnect-sso/issues/55](url)
