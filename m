From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.openai: init at 0.11.4
Date: Tue, 30 Nov 2021 20:02:49 +0000
Message-ID: <147185.rc759618580@nixpkgs.nixlore.dev>
In-Reply-To: <147185.patch.ee3c45f0e46d@nixpkgs.nixlore.dev>
References: <147185@nixpkgs.nixlore.dev> <147185.patch.ee3c45f0e46d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147185#discussion_r759618580
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandas-stubs/default.nix b/pkgs/development/python-modules/pandas-stubs/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    typing-extensions
> +  ];
> +
> +  meta = with lib; {
> +    description = "Type annotations for Pandas";
> +    homepage = https://github.com/VirtusLab/pandas-stubs;

```suggestion
    homepage = "https://github.com/VirtusLab/pandas-stubs";
```
