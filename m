From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mat2: init at 0.12.0
Date: Thu, 11 Mar 2021 23:47:31 +0000
Message-ID: <116005.rc592804780@nixpkgs.nixlore.dev>
In-Reply-To: <116005.patch.c3cdab8fa03f@nixpkgs.nixlore.dev>
References: <116005@nixpkgs.nixlore.dev> <116005.patch.c3cdab8fa03f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116005#discussion_r592804780
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mat2/default.nix b/pkgs/development/python-modules/mat2/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  version = "0.12.0";
> +
> +  disabled = pythonOlder "3.5";
> +
> +  src = fetchFromGitLab {
> +    domain = "0xacab.org";
> +    owner = "jvoisin";
> +    repo = "mat2";

```suggestion
    repo = pname;
```
