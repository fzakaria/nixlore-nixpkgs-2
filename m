From: "cigrainger" <cigrainger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cider: init at 1.3.1308
Date: Fri, 18 Mar 2022 20:16:43 +0000
Message-ID: <164066.rc830323897@nixpkgs.nixlore.dev>
In-Reply-To: <164066.rc827164131@nixpkgs.nixlore.dev>
References: <164066@nixpkgs.nixlore.dev> <164066.rc827164131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164066#discussion_r830323897
X-GitHub-Login: cigrainger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cider/default.nix b/pkgs/applications/audio/cider/default.nix
> @@ -0,0 +1,33 @@
> +{ appimageTools, lib, fetchurl }:
> +
> +appimageTools.wrapType2 rec {
> +  pname = "cider";
> +  version = "1.3.1308";
> +  name = "${pname}-${version}";

@SuperSandro2000 I've just removed it again so you can see in the checks. The basic eval check fails.
