From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyqt6: init at 6.3.1
Date: Tue, 05 Jul 2022 11:18:26 +0000
Message-ID: <177530.rc913681977@nixpkgs.nixlore.dev>
In-Reply-To: <177530.r1028449488@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev> <177530.r1028449488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530#discussion_r913681977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sip/sip-pyqt6.nix b/pkgs/development/python-modules/sip/sip-pyqt6.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  # sip 6.5.1 -> 6.6.1
> +  propagatedBuildInputs = old.propagatedBuildInputs ++ [ ply ];
> +
> +  patches = old.patches ++ [
> +    # cosmetic
> +    ./fix-unbuffer-make-output.patch
> +    # cosmetic

```suggestion
```
