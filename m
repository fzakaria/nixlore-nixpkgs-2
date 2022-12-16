From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-gtk: 0.2.7 -> 0.4.1
Date: Fri, 16 Dec 2022 21:49:01 +0000
Message-ID: <205364.rc1051189183@nixpkgs.nixlore.dev>
In-Reply-To: <205364.patch.64c7c5df40f8@nixpkgs.nixlore.dev>
References: <205364@nixpkgs.nixlore.dev> <205364.patch.64c7c5df40f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205364#discussion_r1051189183
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/catppuccin/default.nix b/pkgs/development/python-modules/catppuccin/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  propagatedBuildInputs = [ pygments ];
> +
> +  meta = with lib; {
> +    description = "Soothing pastel theme for Python";
> +    maintainers = with maintainers; [ fufexan ];
> +    license = licenses.mit;
> +    homepage = "https://github.com/catppuccin/python";

```suggestion
    description = "Soothing pastel theme for Python";
    homepage = "https://github.com/catppuccin/python";
    maintainers = with maintainers; [ fufexan ];
    license = licenses.mit;
```

Missing pythonImportsCheck and tests.
