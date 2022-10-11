From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.pkgs.citus: init at 11.0.6
Date: Tue, 11 Oct 2022 18:44:39 +0000
Message-ID: <191204.rc992669308@nixpkgs.nixlore.dev>
In-Reply-To: <191204.patch.f704784d84f4@nixpkgs.nixlore.dev>
References: <191204@nixpkgs.nixlore.dev> <191204.patch.f704784d84f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191204#discussion_r992669308
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/citus.nix b/pkgs/servers/sql/postgresql/ext/citus.nix
> @@ -0,0 +1,32 @@
> [...]
> +  passthru = {
> +    versionCheck = postgresql.compareVersion "11" >= 0 && postgresql.compareVersion "14" < 0;
> +  };
> +
> +  meta = with lib; {
> +    description = "Transparent, distributed sharding and replication for PostgreSQL";
> +    homepage    = https://www.citusdata.com/;
> +    maintainers = with maintainers; [ ];

[docs say](https://nixos.org/manual/nixpkgs/stable/#reviewing-contributions-new-packages) "Maintainers must be set"
