From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gron: 0.6.0 -> 0.6.1
Date: Thu, 11 Feb 2021 16:15:35 +0000
Message-ID: <112791.rc574632263@nixpkgs.nixlore.dev>
In-Reply-To: <112791.patch.aa79516e0ac8@nixpkgs.nixlore.dev>
References: <112791@nixpkgs.nixlore.dev> <112791.patch.aa79516e0ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112791#discussion_r574632263
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gron/default.nix b/pkgs/development/tools/gron/default.nix
> @@ -2,7 +2,7 @@
>  
>  buildGoPackage rec {

Can we use buildGoModule here?
