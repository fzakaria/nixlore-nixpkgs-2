From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.plyer: init at 2.0.0
Date: Tue, 07 Sep 2021 13:05:23 +0000
Message-ID: <136902.rc703492171@nixpkgs.nixlore.dev>
In-Reply-To: <136902.patch.cbb73d41dfd5@nixpkgs.nixlore.dev>
References: <136902@nixpkgs.nixlore.dev> <136902.patch.cbb73d41dfd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136902#discussion_r703492171
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plyer/default.nix b/pkgs/development/python-modules/plyer/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  pname = "plyer";
> +  version = "2.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "kivy";
> +    repo = "plyer";
> +    rev = "${version}";

```suggestion
    rev = version;
```
