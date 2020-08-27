From: "jobojeha" <jobojeha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Paraview crashes on startup
Date: Thu, 27 Aug 2020 12:20:56 +0000
Message-ID: <96458.c681914027@nixpkgs.nixlore.dev>
In-Reply-To: <96458@nixpkgs.nixlore.dev>
References: <96458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96458#issuecomment-681914027
X-GitHub-Login: jobojeha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like ParaView cannot communicate with your OpenGL driver. Can you try if 
`export LIBGL_ALWAYS_INDIRECT=y` 
changes anything?

Other than that I found quite some issues with ParaView related to ssh and VNC. Could it be that you are currently trying X forwarding? Or is the X server on your local machine?
