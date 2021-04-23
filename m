From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dyndnsc: 0.5.1 -> 0.6.1
Date: Fri, 23 Apr 2021 20:01:47 +0000
Message-ID: <120447.rc619466766@nixpkgs.nixlore.dev>
In-Reply-To: <120447.patch.98822ee896a3@nixpkgs.nixlore.dev>
References: <120447@nixpkgs.nixlore.dev> <120447.patch.98822ee896a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120447#discussion_r619466766
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/json-logging/default.nix b/pkgs/development/python-modules/json-logging/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    owner = "bobbui";
> +    repo = "json-logging-python";
> +    rev = version;
> +    hash = "sha256-0eIhOi30r3ApyVkiBdTQps5tNj7rI+q8TjNWxTnhtMQ=";
> +  };
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/AluisioASG/json-logging-python/commit/6fdb64deb42fe48b0b12bda0442fd5ac5f03107f.patch";

add a link to the pull request
