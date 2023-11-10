From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jazz2: switch to finalAttrs, use runCommandLocal for content, migrate to by-name
Date: Fri, 10 Nov 2023 00:56:51 +0000
Message-ID: <259774.c1804909477@nixpkgs.nixlore.dev>
In-Reply-To: <259774@nixpkgs.nixlore.dev>
References: <259774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259774#issuecomment-1804909477
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please check now, I dropped `xorg.libICE xorg.libSM xorg.libXext` from buildInputs which were required few months ago but it looks like it works now (on both GLFW and SDL2). GLEW dropped too, checked source and it's most probably used only for QT5 backend which is disabled in jazz2, just a leftover from up-upstream nCine.
