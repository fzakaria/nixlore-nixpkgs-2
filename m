From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gscreenshot: init at 3.4.0
Date: Fri, 24 Mar 2023 15:18:01 +0000
Message-ID: <221692.rc1147729233@nixpkgs.nixlore.dev>
In-Reply-To: <221692.patch.6134a7c1016f@nixpkgs.nixlore.dev>
References: <221692@nixpkgs.nixlore.dev> <221692.patch.6134a7c1016f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221692#discussion_r1147729233
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gscreenshot/0001-Changing-paths-to-be-nix-compatible.patch b/pkgs/applications/graphics/gscreenshot/0001-Changing-paths-to-be-nix-compatible.patch
> @@ -0,0 +1,24 @@
> +From bbf31cb38dbe8e7ef4f02e055aefa3dc15418a99 Mon Sep 17 00:00:00 2001
> +From: Richard Davis <davisrichard437@gmail.com>
> +Date: Tue, 24 Jan 2023 19:11:25 -0500
> +Subject: [PATCH] Changing paths to be nix-compatible
> +
> +---
> + dist/desktop/gscreenshot.desktop                    | 2 +-
> + src/gscreenshot/screenshooter/xdg_desktop_portal.py | 2 +-

the hunk for this line seems to be missing?
