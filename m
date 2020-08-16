From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeBinaryWrapper: create binary wrappers
Date: Sun, 16 Aug 2020 09:47:42 +0000
Message-ID: <95569.rc471090965@nixpkgs.nixlore.dev>
In-Reply-To: <95569.patch.64062c91d869@nixpkgs.nixlore.dev>
References: <95569@nixpkgs.nixlore.dev> <95569.patch.64062c91d869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95569#discussion_r471090965
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-binary-wrapper/src/lib/libwrapper/wrapper.nim b/pkgs/build-support/make-binary-wrapper/src/lib/libwrapper/wrapper.nim
> @@ -0,0 +1,102 @@
> [...]
> +import strutils
> +
> +# Wrapper type as used by the wrapper-generation code as well in the actual wrapper.
> +
> +type
> +    SetVar* = object
> +        variable*: string
> +        value*: string

I'd like it to be possible to `SetVar` multiple values from an array in `wrapper.json`.
