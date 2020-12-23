From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wtfutil: init at 0.34.0
Date: Wed, 23 Dec 2020 19:44:12 +0000
Message-ID: <107449.rc548176968@nixpkgs.nixlore.dev>
In-Reply-To: <107449.patch.953eed6cd3f7@nixpkgs.nixlore.dev>
References: <107449@nixpkgs.nixlore.dev> <107449.patch.953eed6cd3f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107449#discussion_r548176968
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wtfutil/default.nix b/pkgs/tools/misc/wtfutil/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "2feaem2ABxquEmNYJgoB2HqCAwDfyE5ch9IvxENu/gc=";
> +  };
> +
> +  vendorSha256 = "NO2pzKM5vX+u3SsQduDr4P2qxmaVZnqFNiCoqf3Glso=";
> +
> +  meta = with stdenv.lib; {
> +    description = "WTF is the personal information dashboard for your terminal.";

```suggestion
    description = "WTF is the personal information dashboard for your terminal";
```
description should not have a period at the end.
