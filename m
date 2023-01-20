From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] free-proxy: init at 1.1.0
Date: Fri, 20 Jan 2023 12:07:40 +0000
Message-ID: <211693.rc1082426821@nixpkgs.nixlore.dev>
In-Reply-To: <211693.patch.6529708814bb@nixpkgs.nixlore.dev>
References: <211693@nixpkgs.nixlore.dev> <211693.patch.6529708814bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211693#discussion_r1082426821
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/free-proxy/default.nix b/pkgs/development/python-modules/free-proxy/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  checkInputs = [ unittestCheckHook ];
> +
> +  unittestFlags = [ "-v" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/jundymek/free-proxy";
> +    description = "Free proxy scraper written in python. It is pypi library -
> +    free to use.";

```suggestion
    description = "Free proxy scraper written in python";
```
