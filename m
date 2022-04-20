From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbox: 3.1.10 -> 3.2.1
Date: Wed, 20 Apr 2022 17:34:19 +0000
Message-ID: <169323.rc854390529@nixpkgs.nixlore.dev>
In-Reply-To: <169323.patch.896c716d1b8f@nixpkgs.nixlore.dev>
References: <169323@nixpkgs.nixlore.dev> <169323.patch.896c716d1b8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169323#discussion_r854390529
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/netbox/default.nix b/pkgs/servers/web-apps/netbox/default.nix
> @@ -75,6 +79,7 @@ py.pkgs.buildPythonApplication rec {
>        django-timezone-field
>        djangorestframework
>        drf-yasg
> +      swagger-spec-validator # from drf-yasg[validation]

That should be moved to `drf-yasg.extras.validation`.
