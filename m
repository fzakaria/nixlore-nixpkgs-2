From: "seam345" <seam345@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugin: disallow EGL-enabled wxGTK with non-EGL-enabled GLEW
Date: Wed, 22 Feb 2023 22:00:41 +0000
Message-ID: <204741.c1440866059@nixpkgs.nixlore.dev>
In-Reply-To: <204741@nixpkgs.nixlore.dev>
References: <204741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204741#issuecomment-1440866059
X-GitHub-Login: seam345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GTK honestly goes a little over my head for how it should be configured, would this fix 
`GLib-GIO-ERROR **: No GSettings schemas are installed on the system`? I keep seeing when opening the file chooser on nixos-unstable branch.

I made a working patch using `wrapGAppsHook` when I found [this issue](https://github.com/NixOS/nixpkgs/issues/16285) 
https://github.com/seam345/nixpkgs/commit/79aa4224d257bd6e8166ae06f883323516e47d47 but hunting for similar issues I found this PR and was unsure if I'm just duplicating work.
