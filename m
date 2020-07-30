From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tvheadend: include dtv scan tables
Date: Thu, 30 Jul 2020 13:46:34 +0000
Message-ID: <94155.rc463007769@nixpkgs.nixlore.dev>
In-Reply-To: <94155.patch.2245c589e9fa@nixpkgs.nixlore.dev>
References: <94155@nixpkgs.nixlore.dev> <94155.patch.2245c589e9fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94155#discussion_r463007769
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tvheadend/default.nix b/pkgs/servers/tvheadend/default.nix
> @@ -1,10 +1,22 @@
> [...]
> +    version = "2020-05-18";
> +    src = fetchFromGitHub {
> +      owner = "tvheadend";
> +      repo = "dtv-scan-tables";
> +      rev = "e3138a506a064f6dfd0639d69f383e8e576609da";
> +      sha256 = "19ac9ds3rfc2xrqcywsbd1iwcpv7vmql7gp01iikxkzcgm2g2b6w";
> +    };
> +    nativeBuildInputs = [ v4l_utils ];

```suggestion
    nativeBuildInputs = [ v4l-utils ];
```
