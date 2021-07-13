From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] parsedmarc: Add package and NixOS module
Date: Tue, 13 Jul 2021 21:38:39 +0000
Message-ID: <125404.rc669128639@nixpkgs.nixlore.dev>
In-Reply-To: <125404.rc646027974@nixpkgs.nixlore.dev>
References: <125404@nixpkgs.nixlore.dev> <125404.rc646027974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125404#discussion_r669128639
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mailsuite/default.nix b/pkgs/development/python-modules/mailsuite/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  propagatedBuildInputs = with pythonPackages; [
> +    dnspython
> +    html2text
> +    mail-parser
> +    IMAPClient
> +  ];
> +

```
  pythonImportsCheck = [ "mailsuite" ];
```

We still want a pythonImportsCheck and basic tests if there are some because when we are rebuilding depending packages the tests are not exectued.
