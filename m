From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add gnome theme for qt6
Date: Tue, 10 Jan 2023 22:16:41 +0000
Message-ID: <182580.c1377966516@nixpkgs.nixlore.dev>
In-Reply-To: <182580@nixpkgs.nixlore.dev>
References: <182580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182580#issuecomment-1377966516
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't build my system, had to go back to a commit prior to this. I can't build qgnomeplatform now regardless so this isn't my system config related.

```
error: builder for '/nix/store/m48wpyly5vgdfgf9v3bpvy4aynhrwz5q-qgnomeplatform-0.8.4.drv' failed with exit code 1;
       last 10 log lines:
       >     qt5waylandclient-config.cmake
       >
       >   Add the installation prefix of "Qt5WaylandClient" to CMAKE_PREFIX_PATH or
       >   set "Qt5WaylandClient_DIR" to a directory containing one of the above
       >   files.  If "Qt5WaylandClient" provides a separate development package or
       >   SDK, be sure it has been installed.
       >
       >
       > -- Configuring incomplete, errors occurred!
       > See also "/build/source/build/CMakeFiles/CMakeOutput.log".
       For full logs, run 'nix log /nix/store/m48wpyly5vgdfgf9v3bpvy4aynhrwz5q-qgnomeplatform-0.8.4.drv'.
```
