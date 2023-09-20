From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] substudy: init at 0.6.10
Date: Wed, 20 Sep 2023 17:38:46 +0000
Message-ID: <256309.rc1331979553@nixpkgs.nixlore.dev>
In-Reply-To: <256309.rc1331970085@nixpkgs.nixlore.dev>
References: <256309@nixpkgs.nixlore.dev> <256309.rc1331970085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256309#discussion_r1331979553
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/substudy/package.nix b/pkgs/by-name/su/substudy/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ];
> +
> +  postFixup = ''
> +    wrapProgram "$out/bin/substudy" \
> +      --prefix PATH : ${lib.makeBinPath [ ffmpeg ]}
> +  '';
> +
> +  meta = with lib; {

Yes, there is only one binary with the same name. Added.
