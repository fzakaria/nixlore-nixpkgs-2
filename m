From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Xtreme-Download-Manager: init at 7.2.11
Date: Wed, 02 Sep 2020 10:38:57 +0000
Message-ID: <96861.rc481971316@nixpkgs.nixlore.dev>
In-Reply-To: <96861.rc481142541@nixpkgs.nixlore.dev>
References: <96861@nixpkgs.nixlore.dev> <96861.rc481142541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96861#discussion_r481971316
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/xtreme-download-manager/default.nix b/pkgs/applications/networking/xtreme-download-manager/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    # this should be the paths from the dependency derivation
> +    makeWrapper ${jdk11}/bin/java $out/bin/${pname} \
> +          --add-flags "-jar $out/${name}.jar"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Powerfull download accelerator and video downloader";
> +    license = licenses.gpl2;

Opened an issue on xdm's repository. Defaulted to gpl2Plus in the meantime.
