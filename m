From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnaural: reinit at 20110606
Date: Thu, 27 May 2021 01:30:55 +0000
Message-ID: <124522.rc640226998@nixpkgs.nixlore.dev>
In-Reply-To: <124522.patch.71445b6673ca@nixpkgs.nixlore.dev>
References: <124522@nixpkgs.nixlore.dev> <124522.patch.71445b6673ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124522#discussion_r640226998
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gnaural/default.nix b/pkgs/applications/audio/gnaural/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    rm -rf $out/share/gnome
> +  '';
> +
> +  meta = with lib; {
> +    description = "Programmable auditory binaural-beat synthesizer";
> +    homepage = "http://gnaural.sourceforge.net/";
> +    maintainers = with maintainers; [ ehmry ];
> +    license = with licenses; [ gpl2 ];

gpl2Only or gpl2Plus?
