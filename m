From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.python-tado: init at 0.9.0
Date: Wed, 30 Dec 2020 17:15:34 +0000
Message-ID: <107956.rc550266381@nixpkgs.nixlore.dev>
In-Reply-To: <107956.patch.112dfd0e21d7@nixpkgs.nixlore.dev>
References: <107956@nixpkgs.nixlore.dev> <107956.patch.112dfd0e21d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107956#discussion_r550266381
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-tado/default.nix b/pkgs/development/python-modules/python-tado/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  version = "0.9.0";
> +
> +  disabled = pythonOlder "3.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "wmalgadey";
> +    repo = "PyTado";
> +    rev = "516aa399a9ca158d3f4981605432062df502d1bd";

```suggestion
    rev = version;
```
