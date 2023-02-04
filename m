From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't get Zink working
Date: Sat, 04 Feb 2023 23:08:20 +0000
Message-ID: <187791.c1416872335@nixpkgs.nixlore.dev>
In-Reply-To: <187791@nixpkgs.nixlore.dev>
References: <187791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187791#issuecomment-1416872335
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`zink_dri.so` is now available for me, but doing `MESA_LOADER_DRIVER_OVERRIDE=zink glxinfo` results with

```
name of display: :0
libGL error: glx: failed to create drisw screen
libGL error: failed to load driver: zink
X Error of failed request:  BadValue (integer parameter out of range for operation)
  Major opcode of failed request:  149 (GLX)
  Minor opcode of failed request:  24 (X_GLXCreateNewContext)
  Value in failed request:  0x0
  Serial number of failed request:  60
  Current serial number in output stream:  61
```
