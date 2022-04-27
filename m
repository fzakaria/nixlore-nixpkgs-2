From: "robert-elles" <robert-elles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki-bin: 2.1.49 -> 2.1.51
Date: Wed, 27 Apr 2022 05:10:46 +0000
Message-ID: <168300.c1110547526@nixpkgs.nixlore.dev>
In-Reply-To: <168300@nixpkgs.nixlore.dev>
References: <168300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168300#issuecomment-1110547526
X-GitHub-Login: robert-elles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, 
trying this new version anki doesn't start and I get the following error:

```
Anki starting...
Initial setup...
Running with temporary Qt5 compatibility shims.
Run with DISABLE_QT5_COMPAT=1 to confirm compatibility with Qt6.
Preparing to run...
libGL error: MESA-LOADER: failed to open swrast: /usr/lib/libstdc++.so.6: version `GLIBCXX_3.4.29' not found (required by /run/opengl-driver/lib/dri/swrast_dri.so) (search paths /run/opengl-driver/lib/dri, suffix _dri)
libGL error: failed to load driver: swrast
Command '['gsettings', 'get', 'org.gnome.desktop.interface', 'gtk-theme']' returned non-zero exit status 1.
Qt warning: WebEngineContext used before QtWebEngineCore::initialize() or OpenGL context creation failed. 
Qt warning: QGLXContext: Failed to create dummy context 
/nix/store/xwi84ffanr87553zjway3c6ygpp8hs3b-anki-bin-2.1.50/share/anki/lib/PyQt6/Qt6/libexec/QtWebEngineProcess: /usr/lib/libz.so.1: no version information available (required by /nix/store/xwi84ffanr87553zjway3c6ygpp8hs3b-anki-bin-2.1.50/share/anki/lib/PyQt6/Qt6/libexec/../lib/libQt6WebEngineCore.so.6)
/nix/store/xwi84ffanr87553zjway3c6ygpp8hs3b-anki-bin-2.1.50/share/anki/lib/PyQt6/Qt6/libexec/QtWebEngineProcess: /usr/lib/libz.so.1: no version information available (required by /nix/store/xwi84ffanr87553zjway3c6ygpp8hs3b-anki-bin-2.1.50/share/anki/lib/PyQt6/Qt6/libexec/../lib/libQt6Gui.so.6)
/nix/store/xwi84ffanr87553zjway3c6ygpp8hs3b-anki-bin-2.1.50/share/anki/lib/PyQt6/Qt6/libexec/QtWebEngineProcess: /usr/lib/libz.so.1: no version information available (required by /nix/store/xwi84ffanr87553zjway3c6ygpp8hs3b-anki-bin-2.1.50/share/anki/lib/PyQt6/Qt6/libexec/../lib/libQt6Gui.so.6)
/nix/store/xwi84ffanr87553zjway3c6ygpp8hs3b-anki-bin-2.1.50/share/anki/lib/PyQt6/Qt6/libexec/QtWebEngineProcess: /usr/lib/libz.so.1: no version information available (required by /nix/store/xwi84ffanr87553zjway3c6ygpp8hs3b-anki-bin-2.1.50/share/anki/lib/PyQt6/Qt6/libexec/../lib/libQt6WebEngineCore.so.6)
/nix/store/xwi84ffanr87553zjway3c6ygpp8hs3b-anki-bin-2.1.50/share/anki/lib/PyQt6/Qt6/libexec/QtWebEngineProcess: /usr/lib/libz.so.1: no version information available (required by /nix/store/xwi84ffanr87553zjway3c6ygpp8hs3b-anki-bin-2.1.50/share/anki/lib/PyQt6/Qt6/libexec/../lib/libQt6Gui.so.6)
/nix/store/xwi84ffanr87553zjway3c6ygpp8hs3b-anki-bin-2.1.50/share/anki/lib/PyQt6/Qt6/libexec/QtWebEngineProcess: /usr/lib/libz.so.1: no version information available (required by /nix/store/xwi84ffanr87553zjway3c6ygpp8hs3b-anki-bin-2.1.50/share/anki/lib/PyQt6/Qt6/libexec/../lib/libQt6Gui.so.6)
Qt info: 

GLImplementation: 
Surface Type: OpenGL
Surface Profile: NoProfile
Surface Version: 2.0
Using Default SG Backend: yes
Using Software Dynamic GL: no
Using Angle: no

Init Parameters:
  *  application-name Anki 
  *  browser-subprocess-path /nix/store/xwi84ffanr87553zjway3c6ygpp8hs3b-anki-bin-2.1.50/share/anki/lib/PyQt6/Qt6/libexec/QtWebEngineProcess 
  *  disable-features DnsOverHttpsUpgrade,ConsolidatedMovementXY,InstalledApp,BackgroundFetch,WebOTP,WebPayments,WebUSB,PictureInPicture 
  *  disable-gpu  
  *  disable-setuid-sandbox  
  *  disable-speech-api  
  *  enable-features NetworkServiceInProcess,TracingServiceInProcess 
  *  enable-threaded-compositing  
 
Starting main loop...
```
