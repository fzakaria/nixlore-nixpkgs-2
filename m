From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwl: 0.3.1 -> 0.4
Date: Mon, 30 Jan 2023 18:28:55 +0000
Message-ID: <212600.r1275710916@nixpkgs.nixlore.dev>
In-Reply-To: <212600@nixpkgs.nixlore.dev>
References: <212600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212600#pullrequestreview-1275710916
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think this is failing successfully:
```
[nix-shell:~/.cache/nixpkgs-review/pr-212600]$ dwl
amdgpu: amdgpu_cs_ctx_create2 failed. (-13)
X11-1 title
X11-1 fullscreen
X11-1 floating
X11-1 selmon 0
X11-1 tags 0 1 0 0
X11-1 layout []=
X11-1 title
X11-1 fullscreen
X11-1 floating
X11-1 selmon 0
X11-1 tags 0 1 0 0
X11-1 layout []=
dwl: backend/x11/output.c:682: handle_x11_present_event: Assertion `buffer->n_busy > 0' failed.
Aborted (core dumped)
```
Nested Wayland-in-X11 is weird so I think this is still good to merge unless someone really wants to write a classic NixOS open-the-terminal-and-run-something test (:

Reviewed-by: ckiee <ckiee@users.noreply.github.com>
