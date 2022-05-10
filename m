From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliam: init at 1.0.0
Date: Tue, 10 May 2022 17:15:58 +0000
Message-ID: <172361.rc869496149@nixpkgs.nixlore.dev>
In-Reply-To: <172361.patch.ba114515f67a@nixpkgs.nixlore.dev>
References: <172361@nixpkgs.nixlore.dev> <172361.patch.ba114515f67a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172361#discussion_r869496149
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cliam/default.nix b/pkgs/tools/security/cliam/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    rev = version;
> +    hash = "sha256-bq7u6pknokyY4WwO1qMYPuY86UZlDgeYEa1AJpk8d+4=";
> +  };
> +
> +  vendorSha256 = "sha256-aGBA97EvIUv9myqcrtltiVxh1/0VtrQy2j9GU6r197g=";
> +
> +  ldflags = [
> +    "-s -w"

does this work?..

```suggestion
    "-s"
    "-w"
```
