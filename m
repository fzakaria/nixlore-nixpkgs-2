From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nifi: init at 1.16.0
Date: Mon, 29 Nov 2021 19:52:55 +0000
Message-ID: <143878.rc758687849@nixpkgs.nixlore.dev>
In-Reply-To: <143878@nixpkgs.nixlore.dev>
References: <143878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143878#discussion_r758687849
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nifi/default.nix b/pkgs/servers/nifi/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    substituteInPlace $out/bin/nifi-env.sh \
> +      --replace "#export JAVA_HOME=/usr/java/jdk1.8.0/" "export JAVA_HOME=${jre8}"
> +  '';
> +
> +  meta = with lib; {
> +    description = ''
> +      An easy to use, powerful, and reliable system to process and distribute data.
> +    '';

```suggestion
    description = "Easy to use, powerful, and reliable system to process and distribute data";
```
