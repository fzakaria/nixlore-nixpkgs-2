From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcuda.so: driver mismatch on nixos-rebuild switch
Date: Wed, 22 Oct 2025 06:21:57 +0000
Message-ID: <255070.c3430662786@nixpkgs.nixlore.dev>
In-Reply-To: <255070@nixpkgs.nixlore.dev>
References: <255070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255070#issuecomment-3430662786
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amarshall, I think making `/run/opengl-driver/lib` more granular to allow `lib{cuda,nvidia_ml}` (idk if we should be moving the rest) from `/run/booted-system` is still on the table; somebody would need to do the change and test it

The gbm comment should no longer be a concern since https://github.com/NixOS/nixpkgs/pull/338109#issuecomment-2345251776
