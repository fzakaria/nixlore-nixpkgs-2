From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audacity: 3.0.2 -> 3.1.3
Date: Tue, 05 Apr 2022 08:16:43 +0000
Message-ID: <152273.c1088406071@nixpkgs.nixlore.dev>
In-Reply-To: <152273@nixpkgs.nixlore.dev>
References: <152273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152273#issuecomment-1088406071
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil tested and works. thank you! just got some warnings. it is ready to be merged. cc @mweinelt @veprbl 

```
$ ./result/bin/audacity

(process:23343): Gdk-CRITICAL **: 12:05:17.854: IA__gdk_screen_get_root_window: assertion 'GDK_IS_SCREEN (screen)' failed

(process:23343): Gdk-CRITICAL **: 12:05:17.855: _gdk_pixmap_new: assertion '(drawable != NULL) || (depth != -1)' failed
./src/gtk/bitmap.cpp(827): assert ""IsOk()"" failed in ConvertToImage(): invalid bitmap
./src/common/image.cpp(2172): assert ""IsOk()"" failed in SetMaskColour(): invalid image
./src/common/image.cpp(2223): assert ""IsOk()"" failed in SetMask(): invalid image
./src/common/image.cpp(1853): assert ""IsOk()"" failed in GetWidth(): invalid image
./src/common/image.cpp(1860): assert ""IsOk()"" failed in GetHeight(): invalid image
./src/common/image.cpp(2112): assert ""IsOk()"" failed in GetAlpha(): invalid image
./src/common/image.cpp(2232): assert ""IsOk()"" failed in HasMask(): invalid image
./src/common/image.cpp(1986): assert ""IsOk()"" failed in GetData(): invalid image

(process:23343): GdkPixbuf-CRITICAL **: 12:05:17.856: gdk_pixbuf_new_from_data: assertion 'data != NULL' failed

(process:23343): Gdk-CRITICAL **: 12:05:17.856: IA__gdk_screen_get_root_window: assertion 'GDK_IS_SCREEN (screen)' failed

(process:23343): Gdk-CRITICAL **: 12:05:17.856: IA__gdk_drawable_get_display: assertion 'GDK_IS_DRAWABLE (drawable)' failed

(process:23343): Gdk-CRITICAL **: 12:05:17.856: IA__gdk_cursor_new_from_pixbuf: assertion 'GDK_IS_DISPLAY (display)' failed

(process:23343): GLib-GObject-CRITICAL **: 12:05:17.856: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
```
