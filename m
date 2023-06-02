From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] id3tool: init at 1.2a
Date: Fri, 02 Jun 2023 21:44:50 +0000
Message-ID: <157290.rc1214870511@nixpkgs.nixlore.dev>
In-Reply-To: <157290.patch.ab81ed6e634b@nixpkgs.nixlore.dev>
References: <157290@nixpkgs.nixlore.dev> <157290.patch.ab81ed6e634b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157290#discussion_r1214870511
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/id3tool/default.nix b/pkgs/applications/audio/id3tool/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "ID3 editing tool";
> +    homepage = "http://nekohako.xware.cx/id3tool/";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [  ];

Consider adding yourself as a maintainer.
