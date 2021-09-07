From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termdbms: init at 2021-09-04
Date: Tue, 07 Sep 2021 13:00:54 +0000
Message-ID: <136961.rc703488920@nixpkgs.nixlore.dev>
In-Reply-To: <136961.patch.4f665d9f4fd1@nixpkgs.nixlore.dev>
References: <136961@nixpkgs.nixlore.dev> <136961.patch.4f665d9f4fd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136961#discussion_r703488920
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/termdbms/default.nix b/pkgs/development/tools/database/termdbms/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  ldflags = [ "-s" "-w" "-X=main.Version=${version}" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/mathaou/termdbms/";
> +    description = "A TUI for viewing and editing database files";
> +    license = licenses.mit;
> +    platforms = platforms.unix;

Set by buildGoModule
