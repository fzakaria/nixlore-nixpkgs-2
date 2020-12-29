From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] transition from paperspace to gradient
Date: Tue, 29 Dec 2020 15:50:33 +0000
Message-ID: <103841.rc549754114@nixpkgs.nixlore.dev>
In-Reply-To: <103841.patch.8750b7f1bcc2@nixpkgs.nixlore.dev>
References: <103841@nixpkgs.nixlore.dev> <103841.patch.8750b7f1bcc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103841#discussion_r549754114
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spinners/default.nix b/pkgs/development/python-modules/spinners/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "HrautHgdcqtC7YoB3PIPMAK/UHQNcVTRL7jJdpv54n8=";
> +  };
> +
> +  propagatedBuildInputs = [ termcolor six log-symbols ];
> +
> +  # tries to use /homeless-shelter to mimic container usage, etc
> +  doCheck = false;
> +

```suggestion
```
