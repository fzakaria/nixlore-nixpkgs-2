From: "jaduff" <jaduff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fflinuxprint: init at 1.1.3-4
Date: Wed, 16 Aug 2023 13:33:02 +0000
Message-ID: <245727.rc1295906313@nixpkgs.nixlore.dev>
In-Reply-To: <245727.rc1278543878@nixpkgs.nixlore.dev>
References: <245727@nixpkgs.nixlore.dev> <245727.rc1278543878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245727#discussion_r1295906313
X-GitHub-Login: jaduff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/fflinuxprint/default.nix b/pkgs/misc/cups/drivers/fflinuxprint/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    runHook preInstall
> +    mkdir -p $out
> +    mv etc $out
> +    mv usr/lib $out
> +    mkdir -p $out/share/cups/model
> +    mv usr/share/ppd/fujifilm/* $out/share/cups/model
> +    runHook postInstall
> +  '';

Changes made according to suggestion
