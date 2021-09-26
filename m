From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citrix_workspace: 21.06.0.28 -> 21.08.0.40; add glib-networking dependency
Date: Sun, 26 Sep 2021 07:21:34 +0000
Message-ID: <138109.c927249087@nixpkgs.nixlore.dev>
In-Reply-To: <138109@nixpkgs.nixlore.dev>
References: <138109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138109#issuecomment-927249087
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, and, as here: 8a815af4280f3e0d5ff740faa7d489e2b9e36829, you need to update `pkgs/top-level/all-packages.nix` to include a new attribute for `citrix_workspace_21_08` and change the default `citrix_workspace` to that.

Sorry I didn't mention it the first time.

I'm not sure why we keep so many around! I can't find download links to any older versions so the one that's on their website is the only one I can install...
