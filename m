From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] contour: 0.3.1.200 -> 0.3.12.262
Date: Tue, 20 Jun 2023 14:38:16 +0000
Message-ID: <238711.c1598920656@nixpkgs.nixlore.dev>
In-Reply-To: <238711@nixpkgs.nixlore.dev>
References: <238711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238711#issuecomment-1598920656
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin failed with
```
In file included from /tmp/nix-build-contour-0.3.12.262.drv-0/source/build/src/contour/display/ContourTerminalDisplay_autogen/mocs_compilation.cpp:2:
In file included from /tmp/nix-build-contour-0.3.12.262.drv-0/source/build/src/contour/display/ContourTerminalDisplay_autogen/EWIEGA46WW/moc_TerminalWidget.cpp:9:
In file included from /tmp/nix-build-contour-0.3.12.262.drv-0/source/build/src/contour/display/ContourTerminalDisplay_autogen/EWIEGA46WW/../../../../../../src/contour/displ>
In file included from /tmp/nix-build-contour-0.3.12.262.drv-0/source/src/contour/TerminalSession.h:17:
/tmp/nix-build-contour-0.3.12.262.drv-0/source/src/contour/Audio.h:11:14: fatal error: 'QtMultimedia/QAudioSink' file not found
    #include <QtMultimedia/QAudioSink>
             ^~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /tmp/nix-build-contour-0.3.12.262.drv-0/source/src/contour/display/TerminalWidget.cpp:16:
In file included from /tmp/nix-build-contour-0.3.12.262.drv-0/source/src/contour/ContourGuiApp.h:18:
In file included from /tmp/nix-build-contour-0.3.12.262.drv-0/source/src/contour/TerminalSessionManager.h:3:
In file included from /tmp/nix-build-contour-0.3.12.262.drv-0/source/src/contour/TerminalSession.h:17:
/tmp/nix-build-contour-0.3.12.262.drv-0/source/src/contour/Audio.h:11:14: fatal error: 'QtMultimedia/QAudioSink' file not found
    #include <QtMultimedia/QAudioSink>
             ^~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
```
for some reason
