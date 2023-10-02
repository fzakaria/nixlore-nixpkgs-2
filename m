From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fit-trackee: init at 0.7.15
Date: Mon, 02 Oct 2023 21:29:21 +0000
Message-ID: <227869.rc1343182308@nixpkgs.nixlore.dev>
In-Reply-To: <227869.patch.bec31afea791@nixpkgs.nixlore.dev>
References: <227869@nixpkgs.nixlore.dev> <227869.patch.bec31afea791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227869#discussion_r1343182308
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-dramatiq/default.nix b/pkgs/development/python-modules/flask-dramatiq/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  disabledTests = [
> +    "test_fast"
> +    "test_other"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Adds Dramatiq support to your Flask application";
> +    homepage = "https://pypi.org/project/flask-dramatiq/";

```suggestion
    homepage = "https://gitlab.com/bersace/flask-dramatiq";
```
