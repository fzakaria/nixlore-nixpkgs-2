From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parlatype: restore, 2.1 -> 3.1
Date: Tue, 11 Oct 2022 00:30:35 +0000
Message-ID: <195379.rc991720653@nixpkgs.nixlore.dev>
In-Reply-To: <195379.patch.16ead09b5e3a@nixpkgs.nixlore.dev>
References: <195379@nixpkgs.nixlore.dev> <195379.patch.16ead09b5e3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195379#discussion_r991720653
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/parlatype/default.nix b/pkgs/applications/audio/parlatype/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    longDescription = ''
> +      Parlatype is a minimal audio player for manual speech transcription, written for the GNOME desktop environment.
> +      It plays audio sources to transcribe them in your favourite text application.
> +      It’s intended to be useful for journalists, students, scientists and whoever needs to transcribe audio files.
> +    '';
> +    homepage = "https://www.parlatype.org/";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ alexshpilkin melchips ];

I would suggest ask @melchips first.
