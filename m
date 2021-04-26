From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] octoprint.python.pkgs.octoprint-ldap: init at 1.1.0
Date: Mon, 26 Apr 2021 07:39:44 +0000
Message-ID: <120689.rc620045225@nixpkgs.nixlore.dev>
In-Reply-To: <120689.patch.f49d32b21887@nixpkgs.nixlore.dev>
References: <120689@nixpkgs.nixlore.dev> <120689.patch.f49d32b21887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120689#discussion_r620045225
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
> @@ -206,6 +206,27 @@ in {
> [...]
> +    };
> +
> +    propagatedBuildInputs = with super; [ ldap ];
> +
> +    meta = with lib; {
> +      description = "Octoprint LDAP auth plugin";
> +      homepage = "https://github.com/gillg/OctoPrint-LDAP";
> +      license = licenses.agpl3;

Looks like that the license is `agpl3Only`.

```suggestion
      license = licenses.agpl3Only;
```
