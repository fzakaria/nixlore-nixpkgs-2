From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] graylog: init at 4.0.8, 4.3.9, 5.0.2
Date: Fri, 10 Mar 2023 01:52:43 +0000
Message-ID: <197524.rc1131862195@nixpkgs.nixlore.dev>
In-Reply-To: <197524.patch.efbcbc56117c@nixpkgs.nixlore.dev>
References: <197524@nixpkgs.nixlore.dev> <197524.patch.efbcbc56117c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197524#discussion_r1131862195
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/graylog/graylog.nix b/pkgs/tools/misc/graylog/graylog.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://packages.graylog2.org/releases/graylog/graylog-${version}.tgz";
> +    inherit sha256;
> +  };
> +
> +  dontBuild = true;
> +  dontStrip = true;

stripping should not be disabled unless it breaks the program.
