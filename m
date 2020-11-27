From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3-resurrect: init at 1.4.3
Date: Fri, 27 Nov 2020 18:22:07 +0000
Message-ID: <97480.rc531724730@nixpkgs.nixlore.dev>
In-Reply-To: <97480.patch.0fb5623d21a1@nixpkgs.nixlore.dev>
References: <97480@nixpkgs.nixlore.dev> <97480.patch.0fb5623d21a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97480#discussion_r531724730
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/i3-resurrect.nix b/pkgs/applications/window-managers/i3/i3-resurrect.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +buildPythonApplication rec {
> +  pname = "i3-resurrect";
> +  version = "1.4.3";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +sha256 = "0h181frdwpqfj9agw43qgicdvzv1i7xwky0vs0ksd8h18qxqp4hr";

```suggestion
    inherit pname version;
    sha256 = "0h181frdwpqfj9agw43qgicdvzv1i7xwky0vs0ksd8h18qxqp4hr";
```
