From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] getmail6: init at 6.9
Date: Mon, 23 Nov 2020 19:02:48 +0000
Message-ID: <104054.rc528930511@nixpkgs.nixlore.dev>
In-Reply-To: <104054.patch.f66f47dd8c5f@nixpkgs.nixlore.dev>
References: <104054@nixpkgs.nixlore.dev> <104054.patch.f66f47dd8c5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104054#discussion_r528930511
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/getmail6/default.nix b/pkgs/tools/networking/getmail6/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "getmail6";
> +  version = "6.9";
> +
> +  src = fetchFromGitHub {
> +    owner = "${pname}";
> +    repo = "${pname}";

```suggestion
    owner = pname;
    repo = pname;
```
