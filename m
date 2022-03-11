From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gasp: init at 0.6.1
Date: Fri, 11 Mar 2022 08:29:05 +0000
Message-ID: <163633.rc824489742@nixpkgs.nixlore.dev>
In-Reply-To: <163633.patch.6ae894915c04@nixpkgs.nixlore.dev>
References: <163633@nixpkgs.nixlore.dev> <163633.patch.6ae894915c04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163633#discussion_r824489742
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gasp/default.nix b/pkgs/development/python-modules/gasp/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [tkinter pygame];
> +
> +  meta = with lib; {
> +    homepage = "https://codeberg.org/GASP/GASP_Code";
> +    description = "GASP is designed to enable absolute beginners to write 1980's style arcade games as an introduction to python.";

```suggestion
    description = "Module which helps to write 1980's style arcade games";
```

Also, see https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes
