From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.woob: init at 3.0
Date: Tue, 13 Apr 2021 00:08:54 +0000
Message-ID: <119215.rc612030970@nixpkgs.nixlore.dev>
In-Reply-To: <119215.rc611633578@nixpkgs.nixlore.dev>
References: <119215@nixpkgs.nixlore.dev> <119215.rc611633578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119215#discussion_r612030970
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/woob/default.nix b/pkgs/development/python-modules/woob/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    nosetests
> +  '';
> +
> +  meta = {
> +    homepage = "https://woob.tech";
> +    description = "Collection of applications and APIs to interact with websites without requiring the user to open a browser";
> +    license = lib.licenses.agpl3;
> +    maintainers = [ lib.maintainers.DamienCassou ];

According to https://gitlab.com/woob/woob/-/blob/master/woob/exceptions.py#L10 it is agpl3Plus.
