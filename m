From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Xtreme-Download-Manager: init at 7.2.11
Date: Thu, 03 Sep 2020 09:58:39 +0000
Message-ID: <96861.rc482858811@nixpkgs.nixlore.dev>
In-Reply-To: <96861.rc481150753@nixpkgs.nixlore.dev>
References: <96861@nixpkgs.nixlore.dev> <96861.rc481150753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96861#discussion_r482858811
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/xtreme-download-manager/default.nix b/pkgs/applications/networking/xtreme-download-manager/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    # create a wrapper that will automatically set the classpath
> +    # this should be the paths from the dependency derivation
> +    makeWrapper ${jdk11}/bin/java $out/bin/${pname} \
> +          --add-flags "-jar $out/${name}.jar"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Powerfull download accelerator and video downloader";

Fixed.
