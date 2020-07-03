From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qv2ray: Init at 2.6.3
Date: Fri, 03 Jul 2020 19:35:54 +0000
Message-ID: <89322.rc449689694@nixpkgs.nixlore.dev>
In-Reply-To: <89322.patch.7489594a0707@nixpkgs.nixlore.dev>
References: <89322@nixpkgs.nixlore.dev> <89322.patch.7489594a0707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89322#discussion_r449689694
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/qv2ray/default.nix b/pkgs/applications/networking/qv2ray/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = "An GUI frontend to v2ray";
> +    homepage = https://qv2ray.github.io/en/;
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [
> +      poscat
> +    ];

```suggestion
    maintainers = with maintainers; [ poscat ];
```
