From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juno-theme: init at 0.0.1
Date: Tue, 09 Mar 2021 20:59:48 +0000
Message-ID: <114437.rc590715380@nixpkgs.nixlore.dev>
In-Reply-To: <114437.rc583782056@nixpkgs.nixlore.dev>
References: <114437@nixpkgs.nixlore.dev> <114437.rc583782056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114437#discussion_r590715380
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/juno/default.nix b/pkgs/data/themes/juno/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    rm $out/share/themes/*/{LICENSE,README.md}
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "GTK themes inspired by epic vscode themes";
> +    homepage = "https://github.com/EliverLara/Juno";
> +    license = licenses.gpl3;

Yes, gpl3 is deprecated and should not be used for new packages.
