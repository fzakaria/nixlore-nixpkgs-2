From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fcitx5: 5.0.3 -> 5.0.4
Date: Fri, 15 Jan 2021 08:26:21 +0000
Message-ID: <109426.rc558026726@nixpkgs.nixlore.dev>
In-Reply-To: <109426@nixpkgs.nixlore.dev>
References: <109426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109426#discussion_r558026726
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/sources.json b/pkgs/tools/inputmethods/fcitx5/sources.json
> @@ -0,0 +1,79 @@
> +{

What is the benefit over this file? There isn't one repo for all the projects and the version numbers are also all over the place. It would be easier to just put a simple shellscript instead of this file and the python script that just called nix-update for all of these packages.
