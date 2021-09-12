From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdownloader2: init at 2.0
Date: Sun, 12 Sep 2021 21:13:23 +0000
Message-ID: <136998.rc706913657@nixpkgs.nixlore.dev>
In-Reply-To: <136998.rc705340429@nixpkgs.nixlore.dev>
References: <136998@nixpkgs.nixlore.dev> <136998.rc705340429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136998#discussion_r706913657
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/jdownloader2/default.nix b/pkgs/applications/networking/jdownloader2/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  '';
> +
> +in stdenv.mkDerivation rec {
> +  pname = "jdownloader2";
> +  version = "2.0";
> +
> +  src = fetchurl {
> +    url = "http://installer.jdownloader.org/JDownloader.jar";

Then please update the URL with that link.
