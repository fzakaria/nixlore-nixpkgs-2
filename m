From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geph: init at 4.7.8
Date: Thu, 19 Jan 2023 15:29:47 +0000
Message-ID: <206817.rc1081438466@nixpkgs.nixlore.dev>
In-Reply-To: <206817.patch.6f7320ac806b@nixpkgs.nixlore.dev>
References: <206817@nixpkgs.nixlore.dev> <206817.patch.6f7320ac806b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206817#discussion_r1081438466
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/geph/default.nix b/pkgs/applications/networking/geph/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +      pname = "gephgui";
> +      inherit version src;
> +
> +      sourceRoot = "source/gephgui-wry/gephgui";
> +
> +      postPatch = ''
> +        rm package-lock.json
> +        ln -s ${./package-lock.json} ./package-lock.json

Why do we need to delete the file?
