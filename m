From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pip-audit: init at 2.0.0
Date: Sat, 12 Mar 2022 22:45:02 +0000
Message-ID: <163588.rc825360225@nixpkgs.nixlore.dev>
In-Reply-To: <163588.patch.1d17d14cb72c@nixpkgs.nixlore.dev>
References: <163588@nixpkgs.nixlore.dev> <163588.patch.1d17d14cb72c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163588#discussion_r825360225
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pip-audit/default.nix b/pkgs/development/tools/pip-audit/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    html5lib
> +    packaging
> +    pip-api
> +    progress
> +    resolvelib
> +  ];
> +
> +  checkInputs = with py.pkgs; [

```suggestion
  checkInputs = [
```
