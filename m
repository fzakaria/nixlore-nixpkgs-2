From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] butt: init at 0.1.37
Date: Sat, 06 May 2023 08:32:50 +0000
Message-ID: <229856.rc1186664245@nixpkgs.nixlore.dev>
In-Reply-To: <229856.rc1185040514@nixpkgs.nixlore.dev>
References: <229856@nixpkgs.nixlore.dev> <229856.rc1185040514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229856#discussion_r1186664245
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/butt/default.nix b/pkgs/applications/audio/butt/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    cp -r usr/share $out/
> +  '';
> +
> +  meta = {
> +    description =
> +      "butt (broadcast using this tool) is an easy to use, multi OS streaming tool";
> +    homepage = "https://danielnoethen.de/butt/";
> +    license = lib.licenses.gpl2;

My time is too valuable to waste on bullshit like this.
