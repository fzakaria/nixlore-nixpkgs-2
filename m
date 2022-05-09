From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crossplane: init at 0.5.7
Date: Mon, 09 May 2022 06:32:23 +0000
Message-ID: <172105.rc867670596@nixpkgs.nixlore.dev>
In-Reply-To: <172105.patch.fb3d02563a31@nixpkgs.nixlore.dev>
References: <172105@nixpkgs.nixlore.dev> <172105.patch.fb3d02563a31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172105#discussion_r867670596
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crossplane/default.nix b/pkgs/development/python-modules/crossplane/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0lv3frfvnvz5wjxwh3mwy8nbypv4i62v4bvy5fv7vd6kmbxy1q9l";
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/nginxinc/crossplane";
> +    description = "NGINX configuration file parser and builder";
> +    licenses = licenses.apsl20;

The license is [Apache Software License](https://github.com/nginxinc/crossplane/blob/master/LICENSE) not the Apple one.

```suggestion
    licenses = licenses.asl20;
```
