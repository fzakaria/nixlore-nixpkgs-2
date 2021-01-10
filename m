From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unbound: optionally support DNS-over-HTTPS
Date: Sun, 10 Jan 2021 14:02:20 +0000
Message-ID: <108151.rc554571974@nixpkgs.nixlore.dev>
In-Reply-To: <108151.patch.e66cdee908cd@nixpkgs.nixlore.dev>
References: <108151@nixpkgs.nixlore.dev> <108151.patch.e66cdee908cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108151#discussion_r554571974
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/unbound/default.nix b/pkgs/tools/networking/unbound/default.nix
> @@ -18,6 +18,9 @@
>    #
>  , withSystemd ? false
>  , systemd ? null
> +  # optionally support for DNS-over-HTTPS as a server
> +, withDoH ? false
> +, libnghttp2 ? null

```suggestion
, libnghttp2
```
