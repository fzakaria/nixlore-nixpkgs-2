From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyfetch: init at 1.1.2
Date: Tue, 26 Jul 2022 23:57:57 +0000
Message-ID: <182944.rc930504556@nixpkgs.nixlore.dev>
In-Reply-To: <182944.patch.ec00575864be@nixpkgs.nixlore.dev>
References: <182944@nixpkgs.nixlore.dev> <182944.patch.ec00575864be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182944#discussion_r930504556
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hyfetch/default.nix b/pkgs/tools/misc/hyfetch/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    '';
> +    homepage = "https://github.com/hykilpikonna/HyFetch";
> +    license = licenses.mit;
> +    mainProgram = "hyfetch";
> +    maintainers = [
> +      maintainers.yisuidenghua
> +    ];
> +    platforms = platforms.all;

You can skip the platform if it's going to build everywhere.
