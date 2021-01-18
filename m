From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valo: init at 0.2.2
Date: Mon, 18 Jan 2021 00:22:04 +0000
Message-ID: <95871.rc559262704@nixpkgs.nixlore.dev>
In-Reply-To: <95871.patch.6b01cdd32d02@nixpkgs.nixlore.dev>
References: <95871@nixpkgs.nixlore.dev> <95871.patch.6b01cdd32d02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95871#discussion_r559262704
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/valo/default.nix b/pkgs/os-specific/linux/valo/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  meta = with lib; {
> +    description =
> +      "A Program to Control Backlights (and other Hardware Lights) in GNU/Linux";
> +    homepage = https://github.com/xrelkd/valo;
> +    license = licenses.gpl3;

gpl3Only or gpl3Plus?
