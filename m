From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pydrive2: init at 1.10.0
Date: Fri, 21 Jan 2022 17:58:54 +0000
Message-ID: <97415.rc789883112@nixpkgs.nixlore.dev>
In-Reply-To: <97415.patch.decb45313390@nixpkgs.nixlore.dev>
References: <97415@nixpkgs.nixlore.dev> <97415.patch.decb45313390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97415#discussion_r789883112
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydrive2/default.nix b/pkgs/development/python-modules/pydrive2/default.nix
> @@ -0,0 +1,38 @@
> +{ lib,
> +  python3,
> +  fetchPypi,
> +  google-api-python-client,
> +  oauth2client,
> +  pyopenssl,
> +  pyyaml,
> +  six,

```suggestion
{ lib,
, python
, fetchPypi
, google-api-python-client
, oauth2client
, pyopenssl
, pyyaml
, six
```
