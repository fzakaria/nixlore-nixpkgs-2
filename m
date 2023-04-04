From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] functiontrace: init at 0.3.7
Date: Tue, 04 Apr 2023 03:52:40 +0000
Message-ID: <222970.rc1156699151@nixpkgs.nixlore.dev>
In-Reply-To: <222970.patch.f2589ad2624c@nixpkgs.nixlore.dev>
References: <222970@nixpkgs.nixlore.dev> <222970.patch.f2589ad2624c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222970#discussion_r1156699151
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/functiontrace/default.nix b/pkgs/development/python-modules/functiontrace/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    toml
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://functiontrace.com";
> +    description = "The Python module for Functiontrace (https://functiontrace.com).";

```suggestion
    description = "The Python module for Functiontrace";
```
