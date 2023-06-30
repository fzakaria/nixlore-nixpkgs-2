From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/bcg: init module, nixos/mqtt2influxdb: init module
Date: Fri, 30 Jun 2023 11:44:12 +0000
Message-ID: <228288.rc1247772208@nixpkgs.nixlore.dev>
In-Reply-To: <228288.rc1205918732@nixpkgs.nixlore.dev>
References: <228288@nixpkgs.nixlore.dev> <228288.rc1205918732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228288#discussion_r1247772208
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bcg/default.nix b/pkgs/development/python-modules/bcg/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/hardwario/bch-gateway";
> +    description = "HARDWARIO Gateway (Python Application «bcg»)";
> +    platforms = platforms.linux;
> +    license = licenses.mit;
> +    maintainers = with maintainers; [cynerd];

Changed
