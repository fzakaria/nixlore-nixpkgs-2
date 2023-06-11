From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guayadeque: init at 0.4.7
Date: Sun, 11 Jun 2023 23:29:18 +0000
Message-ID: <237007.rc1225956539@nixpkgs.nixlore.dev>
In-Reply-To: <237007.r1473859840@nixpkgs.nixlore.dev>
References: <237007@nixpkgs.nixlore.dev> <237007.r1473859840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237007#discussion_r1225956539
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/guayadeque/default.nix b/pkgs/applications/audio/guayadeque/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  ];
> +
> +  cmakeFlags = [ "-DCMAKE_CXX_STANDARD=11" ];
> +
> +  meta = with lib; {
> +    description = "Full Featured Linux media player that can easily manage large collections";
> +    longDescription = ''
> +      Guayadeque is a music management program designed for all music enthusiasts. It is Full Featured Linux media player that can easily manage large collections and uses the Gstreamer media framework.

Break in the 80 column.
