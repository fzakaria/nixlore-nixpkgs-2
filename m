From: "Yureien" <Yureien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expressvpn: init at 3.25.0.13
Date: Tue, 31 May 2022 13:23:35 +0000
Message-ID: <175140.rc885633587@nixpkgs.nixlore.dev>
In-Reply-To: <175140.rc885273158@nixpkgs.nixlore.dev>
References: <175140@nixpkgs.nixlore.dev> <175140.rc885273158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175140#discussion_r885633587
X-GitHub-Login: Yureien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/expressvpn/default.nix b/pkgs/applications/networking/expressvpn/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +      mv usr/ $out/
> +      mv lib/systemd/ $out/lib/
> +      runHook postInstall
> +    '';
> +  };
> +
> +  expressvpndFHS = buildFHSUserEnv {
> +    name = "expressvpnd";

The other nixpkgs I've seen don't seem to suffix the version in FHSUserEnv so I didn't either. Is it needed?
