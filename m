From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolbybcsoftwaredecode: init at april-2018
Date: Thu, 10 Nov 2022 17:31:20 +0000
Message-ID: <196982.rc1019428372@nixpkgs.nixlore.dev>
In-Reply-To: <196982.rc1019337081@nixpkgs.nixlore.dev>
References: <196982@nixpkgs.nixlore.dev> <196982.rc1019337081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196982#discussion_r1019428372
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/dolbybcsoftwaredecode/default.nix b/pkgs/applications/audio/dolbybcsoftwaredecode/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +    homepage = "https://sourceforge.net/projects/dolbybcsoftwaredecode/";
> +
> +    # Project is has source code available, but has no explicit license.
> +    # I asked upstream to assign a license, so maybe this can be free
> +    # in the future, but for now let's play it safe and make it unfree.
> +    license = lib.licenses.unfree;
> +

I sent an email to the discussion list (and SourceForge accepted it), but it never showed up publicly. I assume it's stuck in some moderation queue and nobody's there to accept it.
