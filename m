From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuked-md: init at 1.2
Date: Fri, 11 Aug 2023 15:23:33 +0000
Message-ID: <248513.rc1291501740@nixpkgs.nixlore.dev>
In-Reply-To: <248513.rc1291227161@nixpkgs.nixlore.dev>
References: <248513@nixpkgs.nixlore.dev> <248513.rc1291227161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248513#discussion_r1291501740
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/nuked-md/default.nix b/pkgs/applications/emulators/nuked-md/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +  passthru = {
> +    updateScript = gitUpdater {
> +      rev-prefix = "v";
> +    };
> +  };
> +
> +  meta = with lib; {

Ok.
