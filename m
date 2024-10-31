From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] odmpy: init at 0.8.0; iso639-lang: init at 2.1.0
Date: Thu, 31 Oct 2024 09:39:37 +0000
Message-ID: <248245.rc1824155968@nixpkgs.nixlore.dev>
In-Reply-To: <248245.patch.5cff2a498374@nixpkgs.nixlore.dev>
References: <248245@nixpkgs.nixlore.dev> <248245.patch.5cff2a498374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248245#discussion_r1824155968
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/iso639-lang/default.nix b/pkgs/development/python-modules/iso639-lang/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  propagatedBuildInputs = [ setuptools ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/LBeaudoux/iso639";
> +    description = "A lightweight Python library for the ISO 639 standard";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ gdinh ];

```suggestion
  meta = {
    homepage = "https://github.com/LBeaudoux/iso639";
    description = "A lightweight Python library for the ISO 639 standard";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ gdinh ];
```
