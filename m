From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] listen1: init at 2.31.0
Date: Fri, 22 Sep 2023 13:08:40 +0000
Message-ID: <256639.rc1334358414@nixpkgs.nixlore.dev>
In-Reply-To: <256639.patch.2b6a5a2cd203@nixpkgs.nixlore.dev>
References: <256639@nixpkgs.nixlore.dev> <256639.patch.2b6a5a2cd203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256639#discussion_r1334358414
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/listen1/default.nix b/pkgs/applications/audio/listen1/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +      $out/share/icons/hicolor/512x512/apps/listen1.png
> +  '';
> +
> +  meta = with lib; {
> +    description = "One for all free music in China";
> +    homepage = "http://listen1.github.io/listen1/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ bbigras ];

I think you forgot to change the maintainers.
