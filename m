From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: mesa on darwin
Date: Fri, 14 Jul 2023 22:18:59 +0000
Message-ID: <233265.c1636505781@nixpkgs.nixlore.dev>
In-Reply-To: <233265@nixpkgs.nixlore.dev>
References: <233265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233265#issuecomment-1636505781
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This][1] is a hacky patch I put together that provides OpenGL.framework and a pkg-config wrapper for OpenGL.framework. I was able to build libGLU with it as well as a few Linux-only derivations. Anything that expects GLX (like FreeGLUT) won’t work. Not sure if this is the solution, but it does at least take mesa out of the picture.

[1]: https://gist.github.com/reckenrode/f4886416fbe83bda8167ba2d31c71474
