From: "JBetz" <JBetz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: portaudio build fails when cross-compiling with MinGW-w64 for Windows
Date: Fri, 27 Jan 2023 01:09:20 +0000
Message-ID: <212870.c1405884087@nixpkgs.nixlore.dev>
In-Reply-To: <212870@nixpkgs.nixlore.dev>
References: <212870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212870#issuecomment-1405884087
X-GitHub-Login: JBetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.gnu.org/software/gnulib/manual/html_node/sys_002fioctl_002eh.html says that <sys/ioctl.h> is missing on MinGW, so maybe the issue is trying to use MinGW at all?

UPDATE: https://github.com/PortAudio/portaudio/wiki/Notes_about_building_PortAudio_with_MinGW claims it's possible.
