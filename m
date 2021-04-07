From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monitoring-plugins: 2.2.0 -> 2.3.0
Date: Wed, 07 Apr 2021 08:19:27 +0000
Message-ID: <118716.rc608441144@nixpkgs.nixlore.dev>
In-Reply-To: <118716.patch.18646d4cce70@nixpkgs.nixlore.dev>
References: <118716@nixpkgs.nixlore.dev> <118716.patch.18646d4cce70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118716#discussion_r608441144
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/plugins/default.nix b/pkgs/servers/monitoring/plugins/default.nix
> @@ -1,86 +1,117 @@
> [...]
> -  meta = {
> +  meta = with lib; {
>      description = "Official monitoring plugins for Nagios/Icinga/Sensu and others";
> -    homepage    = "https://www.monitoring-plugins.org";
> -    license     = licenses.gpl2;
> -    platforms   = platforms.linux;
> +    homepage = "https://www.monitoring-plugins.org";
> +    license = licenses.gpl2;

gpl2Only or gpl2Plus?
