From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oscclip: init at 0.4.1
Date: Sat, 14 Jan 2023 01:12:15 +0000
Message-ID: <202587.rc1070186661@nixpkgs.nixlore.dev>
In-Reply-To: <202587.patch.bfa15b30c8cd@nixpkgs.nixlore.dev>
References: <202587@nixpkgs.nixlore.dev> <202587.patch.bfa15b30c8cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202587#discussion_r1070186661
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/oscclip/default.nix b/pkgs/tools/misc/oscclip/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +      This means that they work through ssh sessions for example (given that the terminal supports osc-52 sequences).
> +    '';
> +
> +    homepage = "https://github.com/rumpelsepp/oscclip";
> +
> +    license = licenses.gpl3Only;
> +    maintainers = [ maintainers.traxys ];
> +    platforms = platforms.all;

```suggestion
```
buildPythonApplication defaults to linux+darwin which is only supported by python
