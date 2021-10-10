From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-jellyfin: Init at 1.0.2
Date: Sun, 10 Oct 2021 17:58:16 +0000
Message-ID: <140131.rc725675006@nixpkgs.nixlore.dev>
In-Reply-To: <140131.patch.f11fdeffe304@nixpkgs.nixlore.dev>
References: <140131@nixpkgs.nixlore.dev> <140131.patch.f11fdeffe304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140131#discussion_r725675006
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/jellyfin.nix b/pkgs/applications/audio/mopidy/jellyfin.nix
> @@ -0,0 +1,25 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/jellyfin/mopidy-jellyfin";
> +    description = "Mopidy extension for playing audio files from Jellyfin";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.pstn ];
> +  };
> +}
> +

one final new line to much.
