From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] infisical: init at 0.3.7
Date: Sun, 09 Apr 2023 02:07:32 +0000
Message-ID: <225258.rc1161180784@nixpkgs.nixlore.dev>
In-Reply-To: <225258.patch.a89ddac47116@nixpkgs.nixlore.dev>
References: <225258@nixpkgs.nixlore.dev> <225258.patch.a89ddac47116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225258#discussion_r1161180784
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/infisical/default.nix b/pkgs/development/tools/infisical/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +        securely sync secrets and configs across your team, devices, and infrastructure
> +      '';
> +      mainProgram = "infisical";
> +      homepage = "https://infisical.com/";
> +      downloadPage = "https://github.com/Infisical/infisical/releases/";
> +      license = licenses.mit;
> +      maintainers = [ maintainers.ivanmoreau ];
> +      platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" "aarch64-linux" ];

```suggestion
      platforms = platforms.unix;
```
any reason why it shouldn't work for other linux arches?
