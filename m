From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaynag-battery: init at version `0.2.0`
Date: Thu, 02 Jun 2022 09:59:02 +0000
Message-ID: <175905.rc887782592@nixpkgs.nixlore.dev>
In-Reply-To: <175905.patch.29696267a9cc@nixpkgs.nixlore.dev>
References: <175905@nixpkgs.nixlore.dev> <175905.patch.29696267a9cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175905#discussion_r887782592
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/swaynag-battery/default.nix b/pkgs/applications/misc/swaynag-battery/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "swaynag-battery";
> +  version = "0.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "m00qek";
> +    repo = "${pname}";

```suggestion
    repo = "swaynag-battery"";
```
substituting every occurrence of pname just makes the code hard to read.
