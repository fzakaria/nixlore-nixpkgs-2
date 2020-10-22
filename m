From: "pio2398" <pio2398@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser doesn't start
Date: Thu, 22 Oct 2020 18:48:00 +0000
Message-ID: <101186.c714689929@nixpkgs.nixlore.dev>
In-Reply-To: <101186@nixpkgs.nixlore.dev>
References: <101186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101186#issuecomment-714689929
X-GitHub-Login: pio2398
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had been using mesa from unstable any some application failed to start (ex. steam from flatpak) due GLX error. virt-manager works but I had to disable OpenGL acceleration. Firefox work without any problem but I had graphic glitch in KDE. In logs I had seen libGL error: MESA-LOADER: failed to open radeonsi (search paths /run/opengl-driver/lib/dri) I also had this error when I start VM with OpenGL acceleration. It's seem to be larger problem then qutebrowser.

Switch to mesa from NixOS 20.09 solved all problems.
