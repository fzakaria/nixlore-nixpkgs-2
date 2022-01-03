From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adrgen: init at 0.4.0-beta
Date: Mon, 03 Jan 2022 15:47:06 +0000
Message-ID: <152813.rc777554858@nixpkgs.nixlore.dev>
In-Reply-To: <152813.rc776901309@nixpkgs.nixlore.dev>
References: <152813@nixpkgs.nixlore.dev> <152813.rc776901309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152813#discussion_r777554858
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/adrgen/default.nix b/pkgs/tools/misc/adrgen/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  vendorSha256 = "sha256-aDtUD+KKKSE0TpSi4+6HXSBMqF/TROZZhT0ox3a8Idk=";
> +
> +  doInstallCheck = true;
> +
> +  installCheckPhase = ''
> +    $out/bin/adrgen version
> +  '';

Thanks! I didn't know about these, I'll use `testVersion` for future packages as well :)
