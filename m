From: "f2k1de" <f2k1de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] graylog: init at 4.0.8, 4.3.9, 5.0.2
Date: Fri, 07 Apr 2023 21:34:52 +0000
Message-ID: <197524.rc1160978296@nixpkgs.nixlore.dev>
In-Reply-To: <197524.rc1131860913@nixpkgs.nixlore.dev>
References: <197524@nixpkgs.nixlore.dev> <197524.rc1131860913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197524#discussion_r1160978296
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/graylog/graylog.nix b/pkgs/tools/misc/graylog/graylog.nix
> @@ -0,0 +1,47 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Open source log management solution";
> +    homepage    = "https://www.graylog.org/";
> +    sourceProvenance = with sourceTypes; [ binaryBytecode ];
> +    inherit license;
> +    inherit maintainers;

imho more readable in multiple lines
