From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.parse-type: 0.5.2 -> 0.5.6
Date: Wed, 25 Aug 2021 11:35:59 +0000
Message-ID: <135646.rc695665584@nixpkgs.nixlore.dev>
In-Reply-To: <135646.patch.d0abc6e50b0a@nixpkgs.nixlore.dev>
References: <135646@nixpkgs.nixlore.dev> <135646.patch.d0abc6e50b0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135646#discussion_r695665584
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parse-type/default.nix b/pkgs/development/python-modules/parse-type/default.nix
> @@ -1,28 +1,48 @@
> [...]
>  
> -  checkInputs = [ pytest pytest-runner ];
> -  propagatedBuildInputs = [ parse six ] ++ lib.optional (pythonOlder "3.4") enum34;
> +  propagatedBuildInputs = [
> +    parse
> +    six
> +  ] ++ lib.optional (pythonOlder "3.4") [
> +    enum34

```suggestion
```
