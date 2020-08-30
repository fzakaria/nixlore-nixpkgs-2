From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] databricks-connect: init at 7.1.0
Date: Sun, 30 Aug 2020 00:21:49 +0000
Message-ID: <96638.rc479703735@nixpkgs.nixlore.dev>
In-Reply-To: <96638.patch.2422a8d76383@nixpkgs.nixlore.dev>
References: <96638@nixpkgs.nixlore.dev> <96638.patch.2422a8d76383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96638#discussion_r479703735
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/databricks-connect/default.nix b/pkgs/development/python-modules/databricks-connect/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +      --replace find_spark_home.py .find_spark_home.py-wrapped
> +  '';
> +
> +  JAVA_HOME = "${pkgs.jdk}/lib/openjdk";
> +
> +  meta = with lib; {
> +    description = "Client for connecting to remote Databricks clusters";
> +    homepage = https://pypi.org/project/databricks-connect;

rfc 45
```suggestion
    homepage = "https://pypi.org/project/databricks-connect";
```
