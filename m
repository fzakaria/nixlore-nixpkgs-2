From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parlatype: restore, 2.1 -> 3.1
Date: Thu, 13 Oct 2022 13:54:44 +0000
Message-ID: <195379.rc994678496@nixpkgs.nixlore.dev>
In-Reply-To: <195379.rc991720653@nixpkgs.nixlore.dev>
References: <195379@nixpkgs.nixlore.dev> <195379.rc991720653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195379#discussion_r994678496
X-GitHub-Login: alexshpilkin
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

Sent him an email, so I guess we'll see. (To be clear, he originally introduced this package in https://github.com/NixOS/nixpkgs/pull/57593 and doesn't seem to have touched it since.)
