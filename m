From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limine: init at 4.20230120.0
Date: Mon, 14 Nov 2022 14:15:42 +0000
Message-ID: <194841.rc1021595077@nixpkgs.nixlore.dev>
In-Reply-To: <194841.rc1021589059@nixpkgs.nixlore.dev>
References: <194841@nixpkgs.nixlore.dev> <194841.rc1021589059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194841#discussion_r1021595077
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -0,0 +1,303 @@
> [...]
> +  __setattr__ = dict.__setitem__
> +  __delattr__ = dict.__delitem__
> +
> +  def __init__(self, dct):
> +    for key, value in dct.items():
> +      if hasattr(value, 'keys'):
> +        value = DotDict(value)
> +      self[key] = value

CC-BY-SA requires redistribution under the same license. The licensing of this repository is MIT, see https://github.com/NixOS/nixpkgs/blob/master/COPYING. I would say that is incompatible.
