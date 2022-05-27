From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curtail: init at 1.3.0
Date: Fri, 27 May 2022 17:35:44 +0000
Message-ID: <174712.rc883832996@nixpkgs.nixlore.dev>
In-Reply-To: <174712.patch.ec4c76e0a8c6@nixpkgs.nixlore.dev>
References: <174712@nixpkgs.nixlore.dev> <174712.patch.ec4c76e0a8c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174712#discussion_r883832996
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/curtail/default.nix b/pkgs/applications/graphics/curtail/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +, libwebp
> +, optipng
> +, pngquant
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "curtail";
> +  version = "1.3.0";

```suggestion
  version = "1.3.0";
  format = "other";
```
