From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: 2.38.2 -> 2.38.3
Date: Tue, 27 Dec 2022 11:00:50 +0000
Message-ID: <207864.c1365817226@nixpkgs.nixlore.dev>
In-Reply-To: <207864@nixpkgs.nixlore.dev>
References: <207864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207864#issuecomment-1365817226
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we could try building with `-DENABLE_MINIBROWSER=ON`?

There are lots of things to consider, but please not in a security relevant PR that we intend to backport. The minibrowser is also already enabled, but it complains about missing TLS support.

> TLS/SSL support not available; install glib-networking

```
Enabled features:
 ENABLE_BUBBLEWRAP_SANDBOX ..................... ON
 ENABLE_DOCUMENTATION                            ON
 ENABLE_DRAG_SUPPORT ........................... ON
 ENABLE_GAMEPAD                                  ON
 ENABLE_GLES2 .................................. ON
 ENABLE_INTROSPECTION                            ON
 ENABLE_JOURNALD_LOG ........................... ON
 ENABLE_MEDIA_SOURCE                             ON
 ENABLE_MINIBROWSER ............................ ON
 ENABLE_PDFJS                                    ON
 ENABLE_QUARTZ_TARGET .......................... OFF
 ENABLE_SPELLCHECK                               ON
 ENABLE_TOUCH_EVENTS ........................... ON
 ENABLE_VIDEO                                    ON
 ENABLE_WAYLAND_TARGET ......................... ON
 ENABLE_WEBDRIVER                                ON
 ENABLE_WEB_AUDIO .............................. ON
 ENABLE_WEB_CRYPTO                               ON
 ENABLE_X11_TARGET ............................. ON
 USE_AVIF                                        OFF
 USE_GTK4 ...................................... OFF
 USE_JPEGXL                                      OFF
 USE_LCMS ...................................... ON
 USE_LIBHYPHEN                                   OFF
 USE_LIBSECRET ................................. ON
 USE_OPENGL_OR_ES                                ON
 USE_OPENJPEG .................................. ON
 USE_SOUP2                                       ON
 USE_WOFF2 ..................................... ON
 USE_WPE_RENDERER                                ON
