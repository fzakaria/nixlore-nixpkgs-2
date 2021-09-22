From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.maxcube-api: init at 0.4.3
Date: Wed, 22 Sep 2021 13:33:26 +0000
Message-ID: <138833.rc713947094@nixpkgs.nixlore.dev>
In-Reply-To: <138833.patch.bc68bde97401@nixpkgs.nixlore.dev>
References: <138833@nixpkgs.nixlore.dev> <138833.patch.bc68bde97401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138833#discussion_r713947094
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/maxcube-api/default.nix b/pkgs/development/python-modules/maxcube-api/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    runHook preCheck
> +    ${python.interpreter} -m unittest discover
> +    runHook postCheck
> +  '';
> +
> +  meta = with lib; {
> +    description = "eQ-3/ELV MAX! Cube Python API";
> +    homepage = "https://github.com/hackercowboy/python-maxcube-api/tree/master/tests";

```suggestion
    homepage = "https://github.com/hackercowboy/python-maxcube-api";
```
