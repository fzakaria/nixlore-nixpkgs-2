From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlc: fix headphones mode; libspatialaudio: init at 0.3.0
Date: Fri, 17 Dec 2021 15:07:59 +0000
Message-ID: <150864.rc771466088@nixpkgs.nixlore.dev>
In-Reply-To: <150864.patch.8c0b67f6c11f@nixpkgs.nixlore.dev>
References: <150864@nixpkgs.nixlore.dev> <150864.patch.8c0b67f6c11f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150864#discussion_r771466088
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libspatialaudio/default.nix b/pkgs/development/libraries/libspatialaudio/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +      "Ambisonic encoding / decoding and binauralization library in C++";
> +    homepage = "https://github.com/videolabs/libspatialaudio";
> +    license = lib.licenses.lgpl21Plus;
> +    platforms = lib.platforms.linux;
> +    maintainers = with lib.maintainers; [ krav ];
> +  };
> +}
> +

```suggestion
```
