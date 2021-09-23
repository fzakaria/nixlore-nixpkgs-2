From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_40_=E2=86=92_41?=
Date: Thu, 23 Sep 2021 15:18:11 +0000
Message-ID: <139144.rc714904326@nixpkgs.nixlore.dev>
In-Reply-To: <139144.rc714898697@nixpkgs.nixlore.dev>
References: <139144@nixpkgs.nixlore.dev> <139144.rc714898697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139144#discussion_r714904326
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
> @@ -37,6 +33,7 @@
>  , x11Support ? stdenv.isLinux
>  , waylandSupport ? stdenv.isLinux
>  , libGL
> +, vulkanSupport ? false

https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/3391/diffs#ca9bb7eff80503c97c83505e8acea4002fd87ac6_58_54 it is experimental (and can cause crashes in inspector, according to the commit message from jtojnar).
