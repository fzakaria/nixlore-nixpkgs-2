From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teip: init at 1.2.1
Date: Mon, 09 Aug 2021 05:48:09 +0000
Message-ID: <94094.rc684923126@nixpkgs.nixlore.dev>
In-Reply-To: <94094.patch.cbb5cbd8b28f@nixpkgs.nixlore.dev>
References: <94094@nixpkgs.nixlore.dev> <94094.patch.cbb5cbd8b28f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94094#discussion_r684923126
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/teip/default.nix b/pkgs/tools/misc/teip/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    installShellCompletion --zsh $src/completion/zsh/_teip
> +  '';
> +
> +  meta = with lib; {
> +    description = "Highly efficient \"Masking tape\" for standard input";
> +    longDescription = ''
> +      Select partial standard input and replace with the result of another command efficiently
> +    '';

I'd put in `description` what you put in `longDescription`, "Masking tape" might be a confusing description for some people.
