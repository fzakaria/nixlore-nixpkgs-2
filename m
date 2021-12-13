From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] llama: init at 1.0.1
Date: Mon, 13 Dec 2021 17:03:59 +0000
Message-ID: <150472.rc767951287@nixpkgs.nixlore.dev>
In-Reply-To: <150472@nixpkgs.nixlore.dev>
References: <150472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150472#discussion_r767951287
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/llama/default.nix b/pkgs/applications/misc/llama/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "z1UpU8y4xK+BgKBUbzVcJwIutVkJw+8CGhQgevIdSTo=";
> +  };
> +
> +  meta = with lib; {
> +    description = "Terminal file manager";
> +    homepage = "https://github.com/antonmedv/llama";
> +    license = lib.licenses.mit;

```suggestion
    license = licenses.mit;
```
