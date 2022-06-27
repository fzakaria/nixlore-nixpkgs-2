From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xfconf: init
Date: Mon, 27 Jun 2022 11:39:18 +0000
Message-ID: <179220.rc907287641@nixpkgs.nixlore.dev>
In-Reply-To: <179220.rc906885080@nixpkgs.nixlore.dev>
References: <179220@nixpkgs.nixlore.dev> <179220.rc906885080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179220#discussion_r907287641
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/xfconf.nix b/nixos/modules/programs/xfconf.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +in {
> +  meta = {
> +    maintainers = teams.xfce.members;
> +  };
> +
> +  options = {
> +    programs.xfconf = {

Do you envision a situation where one would want to override `xfconf` for the module but not for the rest of the system the way overlays do?
