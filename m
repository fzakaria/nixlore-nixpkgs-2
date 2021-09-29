From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rar: init at 6.0.2
Date: Wed, 29 Sep 2021 13:06:47 +0000
Message-ID: <139829.rc718492397@nixpkgs.nixlore.dev>
In-Reply-To: <139829.rc718110623@nixpkgs.nixlore.dev>
References: <139829@nixpkgs.nixlore.dev> <139829.rc718110623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139829#discussion_r718492397
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/rar/default.nix b/pkgs/tools/archivers/rar/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +    runHook postCheck
> +  '';
> +
> +  meta = with lib; {
> +    description = "Utility for RAR archives";
> +    homepage = "https://www.rarlab.com/";
> +    license = licenses.unfree;

Could we set meta don't distribute (or however it is called) instead?
