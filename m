From: "sir4ur0n" <sir4ur0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liquibase: add support for Amazon Redshift
Date: Tue, 26 Apr 2022 07:59:45 +0000
Message-ID: <150966.rc858406060@nixpkgs.nixlore.dev>
In-Reply-To: <150966.rc851621144@nixpkgs.nixlore.dev>
References: <150966@nixpkgs.nixlore.dev> <150966.rc851621144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150966#discussion_r858406060
X-GitHub-Login: sir4ur0n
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

Addressed in the latest version
