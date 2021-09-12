From: "remgodow" <remgodow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdownloader2: init at 2.0
Date: Sun, 12 Sep 2021 20:25:30 +0000
Message-ID: <136998.rc706895573@nixpkgs.nixlore.dev>
In-Reply-To: <136998.rc706639849@nixpkgs.nixlore.dev>
References: <136998@nixpkgs.nixlore.dev> <136998.rc706639849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136998#discussion_r706895573
X-GitHub-Login: remgodow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/jdownloader2/default.nix b/pkgs/applications/networking/jdownloader2/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  '';
> +
> +in stdenv.mkDerivation rec {
> +  pname = "jdownloader2";
> +  version = "2.0";
> +
> +  src = fetchurl {
> +    url = "https://installer.jdownloader.org/JDownloader.jar";

I had to restore http://, https:// does not work for installer.jdownloader.org.
Here is the web.archive.org link: https://archive.org/details/jdownloader_202109
Do you want to use it instead of official one?
