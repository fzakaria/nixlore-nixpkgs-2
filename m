From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twtxt: reinit at 1.2.3
Date: Sat, 05 Jun 2021 15:00:42 +0000
Message-ID: <125764.rc646000717@nixpkgs.nixlore.dev>
In-Reply-To: <125764.patch.5e10c9cdf773@nixpkgs.nixlore.dev>
References: <125764@nixpkgs.nixlore.dev> <125764.patch.5e10c9cdf773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125764#discussion_r646000717
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/twtxt/default.nix b/pkgs/applications/networking/twtxt/default.nix
> @@ -1,24 +1,33 @@
> [...]
>    meta = with lib; {
> -    description = "Self-hosted, Twitter-like decentralised microblogging platform";
> -    homepage = "https://github.com/jointwt/twtxt";
> +    description = "Decentralised, minimalist microblogging service for hackers";
> +    homepage = "https://github.com/buckket/twtxt";
>      license = licenses.mit;
>      maintainers = with maintainers; [ siraben ];
> +    platforms = platforms.unix;

```suggestion
```

Python sets platforms to a subset of unix.
