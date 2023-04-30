From: "GrabbenD" <GrabbenD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [AMDGPU/Mesa] Wrong primary adapter with dual GPU setup?
Date: Sun, 30 Apr 2023 18:15:15 +0000
Message-ID: <228586.c1529102526@nixpkgs.nixlore.dev>
In-Reply-To: <228586@nixpkgs.nixlore.dev>
References: <228586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228586#issuecomment-1529102526
X-GitHub-Login: GrabbenD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GrabbenD which commit of hyprland are you on (found in flake.lock)? The one I am using is looking for libdisplay-info, which seems to be only available in unstable.

You can replicate this issue with `5c3684d0cce9b22364afd3515b9b42fb95417d84` commit of Hyprland if you'd like to. fufexan already [bumped](https://github.com/hyprwm/Hyprland/commit/093755d53faa6f44f463a683c1ef9a823afb60db) Flakes in Hyprland Git which is fixed it upstream and there's a [workaround](https://github.com/NixOS/nixpkgs/issues/228586#issuecomment-1528160997) of following nixpkgs in case this happens again in the future... It sounds like it's bound to happen if MESA gets updated anyways 🙁
