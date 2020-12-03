From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cura: 4.7.1 -> 4.8.0
Date: Thu, 03 Dec 2020 17:08:51 +0000
Message-ID: <103941.rc535422601@nixpkgs.nixlore.dev>
In-Reply-To: <103941.patch.d4905adc32a0@nixpkgs.nixlore.dev>
References: <103941@nixpkgs.nixlore.dev> <103941.patch.d4905adc32a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103941#discussion_r535422601
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnest2d/default.nix b/pkgs/development/libraries/libnest2d/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Ultimaker";
> +    repo = "libnest2d";
> +    rev = "31391fd173249ad9b906390058e13b09238fadc8";
> +    sha256 = "1hzqi4z55x76rss3xk7hfqhy9hcaq2jaav5jqxa1aqmbvarr2gla";
> +  };
> +
> +  buildInputs = [ python3 ];

```suggestion
```
Python is not required to build libnest2d.
