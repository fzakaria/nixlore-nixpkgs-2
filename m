From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ppsspp: fix build against ffmpeg 4.4
Date: Fri, 21 May 2021 22:22:12 +0000
Message-ID: <123843.c846291236@nixpkgs.nixlore.dev>
In-Reply-To: <123843@nixpkgs.nixlore.dev>
References: <123843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123843#issuecomment-846291236
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```20:19:483 Core/Config.cpp:1306 I[LOADER]: Loading controller config: /home/anderson/.config/ppsspp/PSP/SYSTEM/controls.ini
20:19:484 Core/Config.cpp:1339 I[LOADER]: Config loaded: '/home/anderson/.config/ppsspp/PSP/SYSTEM/ppsspp.ini'
QObject::connect: No such slot MainWindow::frameSkippinGroup_triggered(QAction *)
20:20:125 Qt/QtMain.cpp:572 I[SYSTEM]: Initializing GL graphics context
20:20:125 OpenGL/GLFeatures.cpp:187 W[G3D]: Unknown GL vendor: 'X.Org'
20:20:125 OpenGL/GLFeatures.cpp:194 I[G3D]: GPU Vendor : X.Org ; renderer: AMD RAVEN (DRM 3.35.0, 5.4.100, LLVM 9.0.1) version str: 4.6 (Core Profile) Mesa 20.1.10 ; GLSL version str: 4.60
20:20:125 Qt/QtMain.cpp:574 I[SYSTEM]: Using thread, starting emu thread
20:20:125 OpenGL/GLRenderManager.cpp:133 I[G3D]: Updating inflight frames to 3
20:20:125 Core/Core.cpp:194 I[G3D]: pixel_res: 200x80. Calling NativeResized()
20:20:125 UI/NativeApp.cpp:1386 I[G3D]: NativeResized - setting flag
20:20:125 UI/NativeApp.cpp:836 I[SYSTEM]: NativeInitGraphics
20:20:127 UI/NativeApp.cpp:905 I[SYSTEM]: NativeInitGraphics completed
20:20:127 UI/DiscordIntegration.cpp:59 I[SYSTEM]: Discord connection initialized
20:20:172 Core/Core.cpp:194 I[G3D]: pixel_res: 960x544. Calling NativeResized()
20:20:172 UI/NativeApp.cpp:1386 I[G3D]: NativeResized - setting flag
20:20:172 UI/NativeApp.cpp:399 E[LOADER]: Failed graphics backends: OPENGL,ALL,ALL,ALL
20:20:172 Core/Config.cpp:624 E[LOADER]: Graphics backend failed for 0, trying another
20:20:172 Core/Config.cpp:649 E[LOADER]: All graphics backends failed
20:20:182 Core/Config.cpp:1420 I[LOADER]: Config saved (got storage permission): '/home/anderson/.config/ppsspp/PSP/SYSTEM/ppsspp.ini'
20:20:183 Core/Config.cpp:1433 I[LOADER]: Controller config saved: /home/anderson/.config/ppsspp/PSP/SYSTEM/controls.ini
20:20:229 UI/NativeApp.cpp:1112 I[G3D]: Resized flag set - recalculating bounds
20:20:229 UI/Screen.cpp:132 I[SYSTEM]: ScreenManager::resized(dp: 1707x967)
amdgpu: os_same_file_description couldn't determine if two DRM fds reference the same file description.
If they do, bad things may happen!
X Error of failed request:  BadAccess (attempt to access private resource denied)
  Major opcode of failed request:  149 (GLX)
  Minor opcode of failed request:  5 (X_GLXMakeCurrent)
  Serial number of failed request:  98
  Current serial number in output stream:  98
20:20:583 UI/DiscordIntegration.cpp:43 E[SYSTEM]: Discord destructor running though g_Discord.Shutdown() has not been called.

```
