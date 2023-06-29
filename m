From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pentestgpt: init at unstable-2023-06-27
Date: Thu, 29 Jun 2023 12:59:14 +0000
Message-ID: <240483.rc1246587122@nixpkgs.nixlore.dev>
In-Reply-To: <240483.patch.059e9e432c7e@nixpkgs.nixlore.dev>
References: <240483@nixpkgs.nixlore.dev> <240483.patch.059e9e432c7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240483#discussion_r1246587122
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pentestgpt/default.nix b/pkgs/tools/security/pentestgpt/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    substituteInPlace requirements.txt \
> +      --replace "playwright==1.28.0" "playwright" \
> +      --replace "beautifulsoup4~=4.11.2" ""
> +  '';
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    beautifulsoup4
> +    black

```suggestion
```
