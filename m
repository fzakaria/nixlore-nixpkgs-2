From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.restinstance: init at 1.3.0
Date: Fri, 01 Sep 2023 09:21:57 +0000
Message-ID: <252734.rc1312793982@nixpkgs.nixlore.dev>
In-Reply-To: <252734.patch.f5195c0effb1@nixpkgs.nixlore.dev>
References: <252734@nixpkgs.nixlore.dev> <252734.patch.f5195c0effb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252734#discussion_r1312793982
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/restinstance/default.nix b/pkgs/development/python-modules/restinstance/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  checkPhase = ''
> +    nox -s test
> +  '';
> +
> +  meta = with lib; {
> +    description = "Robot Framework library for RESTful JSON APIs";
> +    homepage = "https://asyrjasalo.github.io/RESTinstance";

```suggestion
    homepage = "https://asyrjasalo.github.io/RESTinstance";
    changelog = "https://github.com/asyrjasalo/RESTinstance/releases/tag/${version}";
```
