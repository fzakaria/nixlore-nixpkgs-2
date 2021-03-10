From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juno-theme: init at 0.0.1
Date: Wed, 10 Mar 2021 13:29:38 +0000
Message-ID: <114437.rc591506367@nixpkgs.nixlore.dev>
In-Reply-To: <114437.rc583782056@nixpkgs.nixlore.dev>
References: <114437@nixpkgs.nixlore.dev> <114437.rc583782056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114437#discussion_r591506367
X-GitHub-Login: jtojnar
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

`gpl3Only` is the safe choice but it is possible upstream meant `gpl3Plus` so it would be best to ask them ([example](https://github.com/rime/ibus-rime/issues/107)).
