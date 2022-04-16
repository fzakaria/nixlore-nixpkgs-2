From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liquibase: add support for Amazon Redshift
Date: Sat, 16 Apr 2022 12:07:30 +0000
Message-ID: <150966.rc851621144@nixpkgs.nixlore.dev>
In-Reply-To: <150966.patch.e5b0ba7750d1@nixpkgs.nixlore.dev>
References: <150966@nixpkgs.nixlore.dev> <150966.patch.e5b0ba7750d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150966#discussion_r851621144
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/java-modules/redshift_jdbc/default.nix b/pkgs/development/java-modules/redshift_jdbc/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    install -m444 -D $src/share/java/redshift-jdbc42-${version}.jar $out/share/java/redshift-jdbc42.jar
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/aws/amazon-redshift-jdbc-driver/";
> +    description =
> +      "JDBC driver for Amazon Redshift allowing Java programs to connect to a Redshift database";

```suggestion
      "JDBC 4.2 driver for Amazon Redshift allowing Java programs to connect to a Redshift database";
```
