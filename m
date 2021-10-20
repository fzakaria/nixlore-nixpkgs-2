From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt apps are being rendered without Intel iGPU
Date: Wed, 20 Oct 2021 22:36:39 +0000
Message-ID: <142225.c948088485@nixpkgs.nixlore.dev>
In-Reply-To: <142225@nixpkgs.nixlore.dev>
References: <142225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142225#issuecomment-948088485
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also seeing artefacts in qt apps on Intel hardware on current nixos unstable. This happened to me in the past and it was caused by wrong driver in Xorg configuration. This was observable only in environments without compositor.

It seems you use i3. I use it too so it might be that this bug is i3 specific. Can you reproduce it in other environments, e.g. gnome or sway?
