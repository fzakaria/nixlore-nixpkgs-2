From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.cpupower-gui: init at 1.0.0
Date: Mon, 12 Oct 2020 00:57:22 +0000
Message-ID: <100120.rc502991673@nixpkgs.nixlore.dev>
In-Reply-To: <100120.r506237437@nixpkgs.nixlore.dev>
References: <100120@nixpkgs.nixlore.dev> <100120.r506237437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100120#discussion_r502991673
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cpupower/gui.nix b/pkgs/os-specific/linux/cpupower/gui.nix
> @@ -0,0 +1,69 @@
> [...]
> +    mkdir ${placeholder "out"}/share/polkit-1/rules/
> +    cp ../data/polkit/cpupower-gui.rules ${placeholder "out"}/share/polkit-1/rules
> +  '';
> +
> +  meta = with lib; {
> +    description = "Change the frequency limits of your cpu and its governor";
> +    homepage = "https://github.com/vagnum08/cpupower-gui/";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```

https://github.com/vagnum08/cpupower-gui/blob/50bbf4eadbeec4730042e71b17ce41f6afb4715e/cpupower_gui/cpupower-gui.in#L10

or later
