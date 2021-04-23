From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dyndnsc: 0.5.1 -> 0.6.1
Date: Fri, 23 Apr 2021 21:19:26 +0000
Message-ID: <120447.rc619501204@nixpkgs.nixlore.dev>
In-Reply-To: <120447.patch.98822ee896a3@nixpkgs.nixlore.dev>
References: <120447@nixpkgs.nixlore.dev> <120447.patch.98822ee896a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120447#discussion_r619501204
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/json-logging/default.nix b/pkgs/development/python-modules/json-logging/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  meta = with lib; {
> +    description = "JSON Python logging";
> +    longDescription = ''
> +      Python logging library to emit JSON log that can be easily indexed and searchable by logging infrastructure such as ELK, EFK, AWS Cloudwatch, GCP Stackdriver.
> +    '';
> +    homepage = "https://github.com/bobbui/json-logging-python";
> +    license = licenses.asl20;
> +    platforms = platforms.all;

```suggestion
```
