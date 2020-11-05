From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.emv: init at 1.0.11
Date: Thu, 05 Nov 2020 00:32:36 +0000
Message-ID: <102846.rc517712103@nixpkgs.nixlore.dev>
In-Reply-To: <102846@nixpkgs.nixlore.dev>
References: <102846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102846#discussion_r517712103
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-emv/default.nix b/pkgs/development/python-modules/python-emv/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pname = "python-emv";
> +  version = "1.0.9";
> +
> +  src = fetchFromGitHub {
> +    owner = "russss";
> +    repo = "python-emv";
> +    rev = "v${version}";
> +    hash = "sha256:1ldibcy1wgnaimf8ri79lg8im1mhfqajrigfflvizw0hb0ivh8al";

```suggestion
    hash = "1ldibcy1wgnaimf8ri79lg8im1mhfqajrigfflvizw0hb0ivh8al";
```
