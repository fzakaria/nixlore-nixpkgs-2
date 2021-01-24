From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plover: add dev-with-plugins
Date: Sun, 24 Jan 2021 11:04:31 +0000
Message-ID: <110658.rc563274929@nixpkgs.nixlore.dev>
In-Reply-To: <110658.patch.a09ccdbe6051@nixpkgs.nixlore.dev>
References: <110658@nixpkgs.nixlore.dev> <110658.patch.a09ccdbe6051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110658#discussion_r563274929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
> @@ -52,4 +69,45 @@
> [...]
> +  plugins-manager = with python36Packages; buildPythonPackage rec {
> +    pname = "plover-plugins-manager";
> +    version = "0.5.16";
> +
> +    meta = with lib; {
> +      description = "OpenSteno Plover stenography software plugin manager";
> +      maintainers = with maintainers; [ tckmn ];
> +      license     = licenses.gpl2;

gpl2Only or gpl2Plus?
