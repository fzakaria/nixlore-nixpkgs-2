From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakounePlugins.kakoune-gdb: init at 2019-11-24
Date: Mon, 18 Jan 2021 13:20:48 +0000
Message-ID: <98394.rc559562064@nixpkgs.nixlore.dev>
In-Reply-To: <98394.patch.eec358656161@nixpkgs.nixlore.dev>
References: <98394@nixpkgs.nixlore.dev> <98394.patch.eec358656161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98394#discussion_r559562064
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins/kakoune-gdb.nix b/pkgs/applications/editors/kakoune/plugins/kakoune-gdb.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/share/kak/autoload/plugins
> +    cp gdb.kak $out/share/kak/autoload/plugins
> +    cp gdb-output-handler.perl $out/share/kak/autoload/plugins
> +  '';
> +
> +  meta = with stdenv.lib; {

  meta = with lib; {
