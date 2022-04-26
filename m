From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devito: init at unstable-2022-04-22
Date: Tue, 26 Apr 2022 12:24:15 +0000
Message-ID: <165484.rc858648994@nixpkgs.nixlore.dev>
In-Reply-To: <165484.rc857631574@nixpkgs.nixlore.dev>
References: <165484@nixpkgs.nixlore.dev> <165484.rc857631574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165484#discussion_r858648994
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devito/update.py b/pkgs/development/python-modules/devito/update.py
> @@ -0,0 +1,85 @@
> [...]
> +    derivation[lineDer] = f"""    --replace "{requirements[lineReq]}" "" \ \n;"""
> +
> +    key = "pytest-cov"
> +    lineReq = findLine(key,requirements)[0]
> +    lineDer = findLine(key,derivation)[0]
> +    derivation[lineDer] = f"""    --replace "{requirements[lineReq]}" "" \ \n;"""
> +
> +    return derivation

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/mitmproxy/default.nix#L100 

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/kaptan/default.nix#L18
