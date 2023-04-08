From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.niaclass: init at 0.1.3
Date: Sat, 08 Apr 2023 23:21:23 +0000
Message-ID: <214734.rc1161169076@nixpkgs.nixlore.dev>
In-Reply-To: <214734.patch.79e2ee6c143c@nixpkgs.nixlore.dev>
References: <214734@nixpkgs.nixlore.dev> <214734.patch.79e2ee6c143c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214734#discussion_r1161169076
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/niaclass/default.nix b/pkgs/development/python-modules/niaclass/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  format = "pyproject";
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "lukapecnik";
> +    repo = "NiaClass";
> +    rev = "${version}";

```suggestion
    rev = version;
```
