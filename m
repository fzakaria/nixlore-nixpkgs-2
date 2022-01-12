From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijuice: init at 1.7
Date: Wed, 12 Jan 2022 15:38:03 +0000
Message-ID: <154773.rc783192849@nixpkgs.nixlore.dev>
In-Reply-To: <154773.rc783187095@nixpkgs.nixlore.dev>
References: <154773@nixpkgs.nixlore.dev> <154773.rc783187095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154773#discussion_r783192849
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pijuice/default.nix b/pkgs/development/python-modules/pijuice/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "pijuice";
> +  version = "1.7";
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "PiSupply";
> +    repo = "PiJuice";
> +    rev = "3ba6719ab614a3dc7495d5d9c900dd4ea977c7e3";

```suggestion
    # Unfortunately project doesn't tag releases. This commit altered the __version__ field
    rev = "3ba6719ab614a3dc7495d5d9c900dd4ea977c7e3";
```
