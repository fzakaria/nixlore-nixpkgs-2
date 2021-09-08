From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdownloader2: init at 2.0
Date: Wed, 08 Sep 2021 00:07:01 +0000
Message-ID: <136998.rc703930672@nixpkgs.nixlore.dev>
In-Reply-To: <136998.patch.7d075d3b7df0@nixpkgs.nixlore.dev>
References: <136998@nixpkgs.nixlore.dev> <136998.patch.7d075d3b7df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136998#discussion_r703930672
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/jdownloader2/default.nix b/pkgs/applications/networking/jdownloader2/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +        install -Dm755 $dir/JDownloader.jar ''${JDJAR}
> +    fi
> +
> +    ${jre}/bin/java -jar ''${JDDIR}/JDownloader.jar "''${@}"
> +  '';
> +
> +in stdenv.mkDerivation rec {
> +  name = "jdownloader2";

`pname` + `version` is suggested.

```suggestion
  pname = "jdownloader2";
```
