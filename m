From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juno-theme: init at 0.0.1
Date: Wed, 10 Mar 2021 13:26:01 +0000
Message-ID: <114437.rc591502707@nixpkgs.nixlore.dev>
In-Reply-To: <114437.rc583782056@nixpkgs.nixlore.dev>
References: <114437@nixpkgs.nixlore.dev> <114437.rc583782056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114437#discussion_r591502707
X-GitHub-Login: gvolpe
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

I still don't know which one I should use, can anyone clarify?
