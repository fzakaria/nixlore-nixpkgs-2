From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oni2: init at 0.5.7
Date: Tue, 05 Oct 2021 17:28:59 +0000
Message-ID: <136101.rc722458703@nixpkgs.nixlore.dev>
In-Reply-To: <136101.rc699993326@nixpkgs.nixlore.dev>
References: <136101@nixpkgs.nixlore.dev> <136101.rc699993326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136101#discussion_r722458703
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/oni2/common.nix b/pkgs/applications/editors/oni2/common.nix
> @@ -0,0 +1,265 @@
> [...]
> +
> +    nativeBuildInputs = [
> +      jq
> +      nodePackages.esy
> +      gitMinimal
> +      curlMinimal
> +      cacert
> +      python

Just python2 or python27.
