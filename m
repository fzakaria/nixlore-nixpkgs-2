From: "wagnerf42" <wagnerf42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidiaLegacy340 not working: using the wrong libGL.so file
Date: Tue, 27 Apr 2021 11:35:38 +0000
Message-ID: <120602.c827538006@nixpkgs.nixlore.dev>
In-Reply-To: <120602@nixpkgs.nixlore.dev>
References: <120602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120602#issuecomment-827538006
X-GitHub-Login: wagnerf42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe we can just add two symbolic links to fix things up.
like /run/opengl-driver/lib/libGLX_indirect.so.0 redirecting to /run/opengl-driver/lib/libGL.so
and the same for 32bits repositories
