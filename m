From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa updates trigger too many Darwin rebuilds
Date: Sun, 09 Jan 2022 06:02:39 +0000
Message-ID: <152910.c1008236593@nixpkgs.nixlore.dev>
In-Reply-To: <152910@nixpkgs.nixlore.dev>
References: <152910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152910#issuecomment-1008236593
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original issue should be fixed now.

Regarding libglvnd, I'm not sure what the deal is. The X11 implementation for OpenGL with `libGL`/`mesa` probably shouldn't differ much between Linux/BSD and macOS. Probably not worth looking into that, unless there is some maintenance burden associated with that.
