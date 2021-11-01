From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rover: init at 0.1.10
Date: Mon, 01 Nov 2021 11:45:46 +0000
Message-ID: <135778.rc740150980@nixpkgs.nixlore.dev>
In-Reply-To: <135778.rc713320821@nixpkgs.nixlore.dev>
References: <135778@nixpkgs.nixlore.dev> <135778.rc713320821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135778#discussion_r740150980
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/rover/default.nix b/pkgs/development/web/rover/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    longDescription = ''
> +      Rover is a CLI for managing and maintaining data graphs with Apollo Studio.
> +    '';
> +    homepage = "https://www.apollographql.com/docs/rover/";
> +    changelog = "https://github.com/apollographql/rover/blob/main/CHANGELOG.md";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ farlion edude03 ];
> +    platforms = platforms.all;

:+1: done in 41801e346d0175372c906f75c782eb20e706199f
