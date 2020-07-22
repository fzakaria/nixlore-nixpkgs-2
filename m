From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openhantek6022: init at 3.1.1
Date: Wed, 22 Jul 2020 21:48:15 +0000
Message-ID: <93613.rc459103375@nixpkgs.nixlore.dev>
In-Reply-To: <93613.rc458695988@nixpkgs.nixlore.dev>
References: <93613@nixpkgs.nixlore.dev> <93613.rc458695988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93613#discussion_r459103375
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/openhantek6022/default.nix b/pkgs/applications/science/electronics/openhantek6022/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/OpenHantek \
> +      --prefix QT_PLUGIN_PATH : ${qtbase}/${qtbase.qtPluginPrefix}
> +  '';
> +
> +  meta = {
> +    description = "OpenHantek6022 is a free software for Hantek and compatible (Voltcraft/Darkwire/Protek/Acetech) USB digital signal oscilloscopes.";

Sorry, should have seen that
