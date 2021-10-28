From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wayland by default now on KDE (??) + clock broken
Date: Thu, 28 Oct 2021 07:49:16 +0000
Message-ID: <143272.c953588502@nixpkgs.nixlore.dev>
In-Reply-To: <143272@nixpkgs.nixlore.dev>
References: <143272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143272#issuecomment-953588502
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's not supposed to be any changes to the default. If you don't set one via `services.xserver.displayManager.defaultSession`, you might get the wayland version. This should/must be fixed.

Others have mentioned the issue with the clock although I'm not seeing that here.

As for the screen sharing question, applications need wayland support. That really has nothing to do with Plasma or NixOS.
