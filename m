From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python Updates 2022-03-30
Date: Thu, 31 Mar 2022 08:07:11 +0000
Message-ID: <166489.rc839302602@nixpkgs.nixlore.dev>
In-Reply-To: <166489@nixpkgs.nixlore.dev>
References: <166489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166489#discussion_r839302602
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/elasticsearch/default.nix b/pkgs/development/python-modules/elasticsearch/default.nix
> @@ -12,11 +12,11 @@ buildPythonPackage (rec {
>    # there's a clear path forward. See
>    # https://github.com/elastic/elasticsearch-py/issues/1639 for more
>    # info.
> -  version = "7.16.3";

If we follow the comment above we should downgrade to 7.13.X.
