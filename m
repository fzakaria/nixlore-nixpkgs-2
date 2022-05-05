From: "PAI5REECHO" <PAI5REECHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] soundux: init at 0.2.7
Date: Thu, 05 May 2022 00:57:44 +0000
Message-ID: <160181.c1118068698@nixpkgs.nixlore.dev>
In-Reply-To: <160181@nixpkgs.nixlore.dev>
References: <160181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160181#issuecomment-1118068698
X-GitHub-Login: PAI5REECHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't get this to run due to some EGL issues:
```
[00:56:35] [success] Config read
[00:56:35] [success] LibWnck found - Icon support is enabled

(soundux-0.2.7:342196): Gdk-WARNING **: 20:56:35.822: Failed to read portal settings: GDBus.Error:org.freedesktop.DBus.Error.UnknownMethod: No such interface ?org.freedesktop.portal.Settings? on object at path /org/freedesktop/portal/desktop

(soundux-0.2.7:342196): Wnck-WARNING **: 20:56:35.841: libwnck is designed to work in X11 only, no valid display found
[00:56:35] [warning] Failed to get default screen!
[00:56:35] [failure] Could not create IconFetcher instance
[00:56:35] [message] Connected to PipeWire ("pipewire-0") on version "0.3.49"
[00:56:36] [warning] Path "/home/me/audio-clips" does not exist
[00:56:36] [message] Using DISPLAY :0
[00:56:36] [warning] Failed to find iconPath for tray icon
Could not determine the accessibility bus address

(WebKitWebProcess:342222): Gdk-WARNING **: 20:56:36.348: Failed to read portal settings: GDBus.Error:org.freedesktop.DBus.Error.UnknownMethod: No such interface “org.freedesktop.portal.Settings” on object at path /org/freedesktop/portal/desktop
EGLDisplay Initialization failed: EGL_NOT_INITIALIZED
Cannot create EGL context: invalid display (last error: EGL_SUCCESS)
```
