From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lambda-lisp: init at 2022-08-18
Date: Thu, 05 Oct 2023 04:56:53 +0000
Message-ID: <242101.rc1346782266@nixpkgs.nixlore.dev>
In-Reply-To: <242101.rc1346781636@nixpkgs.nixlore.dev>
References: <242101@nixpkgs.nixlore.dev> <242101.rc1346781636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242101#discussion_r1346782266
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lambda-lisp/sources.nix b/pkgs/development/interpreters/lambda-lisp/sources.nix
> @@ -0,0 +1,47 @@
> [...]
> +    owner = "woodrush";
> +    repo = "lambdalisp";
> +    rev = "2119cffed1ab2005f08ab3cfca92028270f08725";
> +    sha256 = "sha256-ml2xQ8s8sux+6GwTw8mID3PEOcH6hn8tyc/UI5tFaO0=";
> +  };
> +
> +  uniCSrc = fetchurl {
> +    url = "https://tromp.github.io/cl/uni.c";

Do you know anywhere I could host it permanently or smth? I'm not sure what to do about situations like this for nixpkgs...
