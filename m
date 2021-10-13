From: "Jakobu5" <Jakobu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nzyme: init at 1.1.1
Date: Wed, 13 Oct 2021 11:53:20 +0000
Message-ID: <141480.rc727981001@nixpkgs.nixlore.dev>
In-Reply-To: <141480.rc727955494@nixpkgs.nixlore.dev>
References: <141480@nixpkgs.nixlore.dev> <141480.rc727955494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141480#discussion_r727981001
X-GitHub-Login: Jakobu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/nzyme/default.nix b/pkgs/servers/web-apps/nzyme/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    unpackPhase = "";
> +    inherit jre;
> +
> +    meta = {
> +        homepage = "https://www.nzyme.org/";
> +        description = "A program to detect attacks against wireless networks";
> +        license = stdenv.lib.licenses.sspl;
> +        #maintainers = with lib.maintainers; [ jakobu5 ];

set via acc1322
