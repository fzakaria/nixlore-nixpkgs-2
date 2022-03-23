From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nested-lookup: init at 0.2.23
Date: Wed, 23 Mar 2022 02:11:36 +0000
Message-ID: <165286.rc832776613@nixpkgs.nixlore.dev>
In-Reply-To: <165286.patch.40a0c13a7005@nixpkgs.nixlore.dev>
References: <165286@nixpkgs.nixlore.dev> <165286.patch.40a0c13a7005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165286#discussion_r832776613
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nested-lookup/default.nix b/pkgs/development/python-modules/nested-lookup/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Python functions for working with deeply nested documents (lists and dicts)";
> +    homepage = "https://github.com/russellballestrini/nested-lookup";
> +    license = licenses.publicDomain;
> +    maintainers = with maintainers; [
> +      tboerger
> +    ];

```suggestion
    maintainers = with maintainers; [ tboerger ];
```
