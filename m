From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wine WOW builds don't support 32-bit gstreamer
Date: Sat, 04 Mar 2023 19:41:42 +0000
Message-ID: <132352.c1454853455@nixpkgs.nixlore.dev>
In-Reply-To: <132352@nixpkgs.nixlore.dev>
References: <132352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132352#issuecomment-1454853455
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May have a point there. Right now, we're adding both 32 and 64 bit libs into buildInputs: https://github.com/NixOS/nixpkgs/blob/f71c25b983d2724a3e98266ebee801088f504856/pkgs/applications/emulators/wine/base.nix#L66

**EDIT** but I don't really see how we could do anything else for the WOW version and the the description is about the 32 version, right? We're doing the correct thing for that: https://github.com/NixOS/nixpkgs/blob/f71c25b983d2724a3e98266ebee801088f504856/pkgs/applications/emulators/wine/packages.nix#L12
