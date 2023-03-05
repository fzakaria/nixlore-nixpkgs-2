From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wmenu: init at 0.1.2
Date: Sun, 05 Mar 2023 08:04:44 +0000
Message-ID: <218300.rc1125617092@nixpkgs.nixlore.dev>
In-Reply-To: <218300.patch.c4c109f8215e@nixpkgs.nixlore.dev>
References: <218300@nixpkgs.nixlore.dev> <218300.patch.c4c109f8215e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218300#discussion_r1125617092
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wmenu/default.nix b/pkgs/applications/misc/wmenu/default.nix
> @@ -0,0 +1,47 @@
> +{ lib
> +, stdenv
> +, fetchFromSourcehut
> +, fetchpatch
> +, pkg-config
> +, cmake

you can also remove `cmake` here, and also there is still an erroneous commit to "argocd-autopilot" in this PR,
if you got to "Commits" tab of this PR, you can see it there.
