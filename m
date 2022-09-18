From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hmm: Adds h-m-m.
Date: Sun, 18 Sep 2022 21:49:44 +0000
Message-ID: <191826.rc973779792@nixpkgs.nixlore.dev>
In-Reply-To: <191826.patch.a8f7d03344bd@nixpkgs.nixlore.dev>
References: <191826@nixpkgs.nixlore.dev> <191826.patch.a8f7d03344bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191826#discussion_r973779792
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/hmm/default.nix b/pkgs/applications/editors/hmm/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  meta = with lib; {
> +    description = "h-m-m is a simple, fast, keyboard-centric terminal-based tool for working with mind maps.";
> +    homepage = "https://github.com/nadrad/h-m-m";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ tartavull ];
> +  };
> +}

You probably need to add this package to pkgs/top-level/all-packages.nix as well, I don't think I see it in this PR.
