From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.anyconfig: init at 0.12.0
Date: Wed, 23 Mar 2022 02:12:06 +0000
Message-ID: <165283.rc832776821@nixpkgs.nixlore.dev>
In-Reply-To: <165283.patch.151e1ba03e34@nixpkgs.nixlore.dev>
References: <165283@nixpkgs.nixlore.dev> <165283.patch.151e1ba03e34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165283#discussion_r832776821
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anyconfig/default.nix b/pkgs/development/python-modules/anyconfig/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Python library provides common APIs to load and dump configuration files in various formats";
> +    homepage = "https://github.com/ssato/python-anyconfig";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [
> +      tboerger
> +    ];

```suggestion
    maintainers = with maintainers; [ tboerger ];
```
