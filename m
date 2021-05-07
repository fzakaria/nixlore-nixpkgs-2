From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] torf-cli: init at 3.4.0
Date: Fri, 07 May 2021 15:12:15 +0000
Message-ID: <121989.rc628293038@nixpkgs.nixlore.dev>
In-Reply-To: <121989.patch.bce0f9cebea2@nixpkgs.nixlore.dev>
References: <121989@nixpkgs.nixlore.dev> <121989.patch.bce0f9cebea2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121989#discussion_r628293038
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flatbencode/default.nix b/pkgs/development/python-modules/flatbencode/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  checkInputs = [ pytestCheckHook hypothesis ];
> +
> +  disabled = pythonOlder "3.4";
> +
> +  meta = with lib; {
> +    description =
> +      "Fast, safe and non-recursive implementation of Bittorrent bencoding for Python 3";

```suggestion
  meta = with lib; {
    description = "Fast, safe and non-recursive implementation of Bittorrent bencoding for Python 3";
```
