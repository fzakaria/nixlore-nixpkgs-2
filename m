From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jami: 20220726.1515.da8d1da -> 20220825.0828.c10f01f
Date: Mon, 31 Oct 2022 20:46:00 +0000
Message-ID: <198068.rc1009856537@nixpkgs.nixlore.dev>
In-Reply-To: <198068.patch.c765c2d079a1@nixpkgs.nixlore.dev>
References: <198068@nixpkgs.nixlore.dev> <198068.patch.c765c2d079a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198068#discussion_r1009856537
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/jami/client-qt.nix b/pkgs/applications/networking/instant-messengers/jami/client-qt.nix
> @@ -21,7 +21,7 @@
>  , qtsvg
>  , qtwebengine
>  , qtwebchannel
> -, withWebengine ? false
> +, withWebengine ? true

Is this now always required? Then we can remove the option completely.
