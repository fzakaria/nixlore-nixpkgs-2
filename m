From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bigeye-cli: init at 0.3.42
Date: Thu, 14 Sep 2023 00:53:19 +0000
Message-ID: <255043.rc1325213644@nixpkgs.nixlore.dev>
In-Reply-To: <255043.patch.4aca9bab5897@nixpkgs.nixlore.dev>
References: <255043@nixpkgs.nixlore.dev> <255043.patch.4aca9bab5897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255043#discussion_r1325213644
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/bigeye-cli/default.nix b/pkgs/tools/admin/bigeye-cli/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    hash = "sha256-NcSOnsEvyrqGmoFXiqdLCPoC62/Hwd2waiWtMwevUqY=";
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://pypi.org/project/bigeye-cli/";
> +    description = "Bigeye CLI offers developer tools for maintaining your developer workspace.";
> +    mainProgram = "bigeye";
> +    maintainers = with maintainers; [ ];

Please add yourself.
