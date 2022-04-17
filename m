From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] devilutionx: 1.3.0 -> 1.4.0
Date: Sun, 17 Apr 2022 04:16:39 +0000
Message-ID: <169005.rc851700211@nixpkgs.nixlore.dev>
In-Reply-To: <169005.patch.47586fec7e92@nixpkgs.nixlore.dev>
References: <169005@nixpkgs.nixlore.dev> <169005.patch.47586fec7e92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169005#discussion_r851700211
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/SDL_audiolib/default.nix b/pkgs/development/libraries/SDL_audiolib/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    "-DUSE_DEC_ADLMIDI=OFF"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Audio decoding, resampling and mixing library for SDL";
> +    homepage = "https://github.com/realnc/SDL_audiolib";
> +    license = licenses.lgpl3Plus;
> +    maintainers = with maintainers; [ SuperSandro2000 ];

Thanks! :+1:
