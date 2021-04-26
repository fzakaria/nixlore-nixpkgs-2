From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] octoprint.python.pkgs.octoprint-ldap: init at 1.1.0
Date: Mon, 26 Apr 2021 07:39:42 +0000
Message-ID: <120689.rc620045179@nixpkgs.nixlore.dev>
In-Reply-To: <120689.patch.f49d32b21887@nixpkgs.nixlore.dev>
References: <120689@nixpkgs.nixlore.dev> <120689.patch.f49d32b21887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120689#discussion_r620045179
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
> @@ -206,6 +206,27 @@ in {
>      };
>    };
>  
> +  octoprint-ldap = buildPlugin rec {
> +    pname = "OctoPrint-LDAP";
> +    version = "1.1.0";

Would make our lives easier: https://github.com/gillg/OctoPrint-LDAP/issues/16
