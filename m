From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qmk: init at 0.0.45
Date: Fri, 02 Apr 2021 20:01:47 +0000
Message-ID: <118340.rc606397018@nixpkgs.nixlore.dev>
In-Reply-To: <118340.patch.01e779757973@nixpkgs.nixlore.dev>
References: <118340@nixpkgs.nixlore.dev> <118340.patch.01e779757973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118340#discussion_r606397018
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qmk/default.nix b/pkgs/tools/misc/qmk/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  # no tests implemented
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A program to help users work with QMK Firmware";
> +    homepage = "https://github.com/qmk/qmk_cli";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];

```suggestion
    maintainers = with maintainers; [ bhipple ];
```
I use `qmk` built on NixOS (via a hacky local branch + NUR) and can help a little to maintain this.
