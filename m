From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] somebar: init at 1.0.0
Date: Thu, 28 Jul 2022 14:22:18 +0000
Message-ID: <183164.rc932282562@nixpkgs.nixlore.dev>
In-Reply-To: <183164.patch.f6c7c8ca99e0@nixpkgs.nixlore.dev>
References: <183164@nixpkgs.nixlore.dev> <183164.patch.f6c7c8ca99e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183164#discussion_r932282562
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/somebar/default.nix b/pkgs/applications/misc/somebar/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  prePatch = "cp ${configFile} src/config.hpp";
> +
> +  meta = with lib; {
> +    homepage = "https://git.sr.ht/~raphi/somebar";
> +    description = "dwm-like bar for dwl";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ magnouvean ];
> +    platforms = platforms.all;

I don't think that's needed if you're not restricting the platforms.
