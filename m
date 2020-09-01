From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Xtreme-Download-Manager: init at 7.2.11
Date: Tue, 01 Sep 2020 13:47:59 +0000
Message-ID: <96861.rc481150753@nixpkgs.nixlore.dev>
In-Reply-To: <96861.patch.b0ec1de8f647@nixpkgs.nixlore.dev>
References: <96861@nixpkgs.nixlore.dev> <96861.patch.b0ec1de8f647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96861#discussion_r481150753
X-GitHub-Login: OPNA2608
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

```suggestion
    description = "Powerful download accelerator and video downloader";
```
